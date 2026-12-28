# Renderização nativa e integração com ZenithOS

## Escopo da Etapa 4

A Etapa 4 conclui a Fase 2 com uma saída gráfica nativa. O núcleo do renderer é escrito em Nebula dentro de `source/main.nbx`. O renderer não gera HTML, CSS ou DOM e não depende de navegador. Para produzir o ELF freestanding de demonstração, o compilador Nebula emite C11 como representação intermediária do programa `.nbx`; a lógica da NML, o runtime e o renderer continuam implementados em Nebula. O executor C11 host também é usado nos testes.

O caminho de apresentação é:

`NML → AST → IR → árvore visual/layout → rasterizador de software → frame ARGB32 → adaptador ZenithOS → syscall GraphicsPresent → framebuffer GOP`.

## Superfície e formato de pixels

`NmlGraphicsSurface` contém dimensões físicas, dimensões lógicas, cor de limpeza, geração, ciclo de vida e buffer de pixels. Os pixels são valores u64 com ARGB32 nos 32 bits inferiores, mantendo compatibilidade com listas genéricas da Nebula. O adaptador de plataforma entrega os valores como u64 contíguos; o kernel reduz cada valor aos 32 bits do pixel.

Limites do backend:

- largura e altura físicas entre 1 e 8192 pixels;
- no máximo 16.777.216 pixels por superfície;
- dimensões lógicas independentes das dimensões físicas;
- mapeamento determinístico entre coordenadas lógicas e pixels;
- clipping por viewport e por região de atualização;
- composição alfa inteira, sem ponto flutuante.

Cores aceitas: `#RRGGBB`. A superfície armazena o canal alfa como opaco; a opacidade de elemento é aplicada durante a composição. Formatos de saída GOP suportados: 0 (RGB reservado) e 1 (BGR reservado). Formatos de máscara arbitrária não são aceitos nesta etapa.

## Elementos e desenho

A árvore visual é percorrida em profundidade, na ordem declarada, preservando a ordem de composição. O backend desenha:

- janelas, painéis e cartões com preenchimento opcional;
- botões e campos com preenchimento e borda padrão;
- texto por atlas bitmap 5×7;
- separadores;
- imagens registradas no gerenciador de recursos, com escala por vizinho mais próximo;
- opacidade e composição sobre os pixels já presentes.

A fonte bitmap cobre letras latinas ASCII sem distinção de caixa, dígitos e pontuação básica. Caracteres fora do atlas recebem um glifo substituto. A etapa não inclui shaping tipográfico, fontes vetoriais, ligaduras ou métricas Unicode completas.

As propriedades visuais extraídas da IR incluem texto/conteúdo, cor de fundo, cor do texto, cor da borda, largura da borda, opacidade e identificador do recurso de imagem.

## Recursos

`nml_graphics_recurso_registrar` registra imagens como buffers de pixels com dimensões validadas e ID único. A renderização de `imagem` consulta o recurso pelo ID. `nml_graphics_recurso_descartar` encerra e libera individualmente o buffer; descartar o contexto libera todos os recursos e a superfície.

Recursos externos ausentes não são carregados implicitamente nem acessam a rede. O hospedeiro carrega os bytes, valida o formato e registra o buffer na NML.

## Atualização reativa e composição incremental

`nml_graphics_layout_reativo` aplica propriedades reativas à cópia da árvore visual. Os nomes reconhecidos incluem `texto`, `conteudo`, `rotulo`, `valor`, `cor_fundo`, `cor_texto`, `cor_borda` e `opacidade`.

`nml_graphics_renderizar_reativo` consome a lista de elementos invalidados pelo ciclo reativo. Para cada região suja, o backend limpa somente o retângulo afetado e reapresenta a árvore inteira recortada nessa região. Isso preserva a ordem de z e elementos sobrepostos sem rasterizar a superfície completa.

## Entrada e hit testing

O hit testing percorre os filhos em ordem inversa de composição, retornando o controle interativo mais alto sob o ponto. Os tipos interativos iniciais são `botao`, `campo`, `lista` e `controle`.

`nml_graphics_entrada_processar` converte eventos do hospedeiro em eventos reativos:

- `pointer_down` → `pressionar`;
- `pointer_up` ou `click` → `clique`;
- `pointer_move` → `mover`;
- `tecla` → evento de teclado no elemento de destino informado;
- `foco` e `desfoco` → transições de foco.

A NML não lê hardware diretamente. O sistema hospedeiro ou os drivers do kernel fornecem os eventos já normalizados. A fila, o foco por processo, o ABI de polling e o adaptador NML estão implementados. O kernel inicializa o controlador PS/2 i8042, normaliza scancodes Set 1, acumula movimento relativo do mouse em coordenadas limitadas e publica PointerMove, PointerDown e PointerUp. USB HID, multitouch, key-up, layout de teclado/Unicode e hotplug não fazem parte do suporte inicial.

## Backend ZenithOS

O bootloader do ZenithOS já preenche `BootInfo.framebuffer` com endereço físico, tamanho, largura, altura, stride e formato GOP. O kernel valida os campos e inicializa o serviço de framebuffer quando a informação está disponível. A ausência de framebuffer não impede o boot, mas desabilita a apresentação gráfica.

A NML expõe:

- `nml_graphics_backend_iniciar_zenithos`: consulta o GOP real por `graphics_info` e configura a superfície somente quando largura e altura coincidem;
- `nml_graphics_backend_configurar_zenithos`: valida dimensões, stride e formato recebidos pelo hospedeiro;
- `nml_graphics_backend_definir_zenithos`: compatibilidade para configurar stride e formato usando as dimensões da superfície;
- `nml_graphics_backend_frame`: prepara um frame com metadados de apresentação;
- `nml_graphics_backend_apresentar`: envia a lista contígua de pixels ao helper nativo de apresentação;
- `nml_zenithos_frame_preparar`: converte a superfície para o formato físico solicitado.

O contrato compartilhado do ZenithOS está em `include/zenith/graphics/abi.hpp`. `FrameRequest` contém tamanho, versão, dimensões, stride, formato, ponteiro para pixels u64 e contagem de pixels. O registro `NmlZenithOSFrame` é o modelo interno da NML; o helper nativo da Nebula serializa seus campos para o `FrameRequest` binário de 40 bytes, com versão 1. O tamanho e a versão são verificados pelo kernel.

A syscall `GraphicsGetInfo` (número 16, ABI 1.5) retorna um `DisplayInfo` versionado de 32 bytes com dimensões e formato GOP. A syscall `GraphicsPresent` (número 15, ABI 1.5) recebe o endereço de um `FrameRequest` do processo atual. O kernel valida o cabeçalho, dimensões, stride, formato, contagem e cada bloco do buffer de usuário; copia em blocos limitados e converte os 32 bits inferiores de cada u64 para o framebuffer de 32 bits. O endereço físico do framebuffer nunca é exposto ao processo.

API de user space: `zenith::user::graphics::query` e `zenith::user::graphics::present`, em `include/zenith/user/graphics.hpp`; `zenith::user::input::poll`, em `include/zenith/user/input.hpp`.

O subsistema de entrada mantém uma fila FIFO limitada a 128 eventos normalizados. `InputPoll` (syscall 17) entrega eventos somente ao processo focado, sem bloquear quando a fila está vazia. Drivers de hardware publicam eventos pela API interna `zenith::input::events::publish`. O polling PS/2 publica `PointerMove` quando as coordenadas relativas mudam, além de `PointerDown` e `PointerUp`. A NML consome esses eventos por `nml_graphics_backend_entrada_zenithos`, que converte ponteiro, teclado e foco em eventos do runtime reativo. A aplicação fornece o ID do elemento atualmente focado para encaminhamento de teclado.

No backend C da Nebula, `graphics_info()` retorna uma lista com status, largura, altura, stride e formato. `graphics_present(..., pixels, count)` recebe a lista contígua, valida seus metadados e constrói exatamente o `FrameRequest` de 40 bytes antes de executar a syscall. O helper só executa as interrupções quando o aplicativo é compilado para x86-64 com `-D__ZENITHOS__`; em outros hosts retorna Unsupported.

O serviço aceita GOP RGB/BGR de 32 bits. GOP com bitmasks arbitrárias, aceleração GPU, múltiplas janelas, composição entre processos e gerenciamento de display hotplug permanecem fora deste contrato inicial.

## Aplicação demonstrativa

A aplicação `source/zenith_demo.nbx` analisa a interface demonstrativa, cria runtime e layout, rasteriza a janela no framebuffer, apresenta o primeiro frame, recebe um evento de teclado ou ponteiro, atualiza um Signal e apresenta o frame incremental. O documento visual equivalente está em `examples/zenith_demo.nml`. O workflow compila o programa `.nbx` por meio do backend C da Nebula, liga um ELF freestanding e o incorpora ao kernel como processo de user space. Durante o boot QEMU, o teste envia Enter pelo monitor do emulador à controladora PS/2 virtual; a aplicação só termina depois de receber o evento real do driver, verificar o Signal atualizado e apresentar o segundo frame. Eventos `PointerMove` e `PointerDown` sem alteração reativa não provocam reapresentação desnecessária. A demo é finita para que o teste de boot verifique o resultado; uma aplicação de produção pode manter o mesmo pipeline em um loop contínuo. O demo limita a tela a 1.048.576 pixels para respeitar o orçamento de memória do processo de teste; o motor NML mantém seu limite independente de até 16.777.216 pixels.

## APIs NML

- `nml_graphics_superficie_criar`
- `nml_graphics_superficie_clonar`
- `nml_graphics_recurso_registrar`
- `nml_graphics_recurso_descartar`
- `nml_graphics_renderizar`
- `nml_graphics_renderizar_incremental`
- `nml_graphics_layout_reativo`
- `nml_graphics_renderizar_reativo`
- `nml_graphics_hit_test`
- `nml_graphics_entrada_processar`
- `nml_graphics_backend_iniciar_zenithos`
- `nml_graphics_backend_configurar_zenithos`
- `nml_graphics_backend_definir_zenithos`
- `nml_graphics_backend_frame`
- `nml_graphics_backend_apresentar`
- `nml_graphics_backend_entrada_zenithos`
- `nml_zenithos_frame_preparar`
- `nml_graphics_descartar`

## Testes e validação

A suíte da NML carrega a fixture `testes/fixtures/aplicacao_demo_nativa.nml`, converte para IR e layout e executa a renderização em uma superfície de software. Os casos verificam extração de estilo e texto, cores, composição alfa, atlas bitmap, recursos, ordem de composição, hit testing, eventos de teclado e ponteiro, atualização reativa incremental, conversão GOP e descarte.

O repositório ZenithOS tem testes host-side para o serviço de framebuffer e para a syscall, incluindo validação de processo proprietário, tamanho, dimensões, formato, buffer truncado e cópia de pixels. O workflow isolado compila os módulos gráficos e de syscall sem depender de outras partes do kernel.

- NML: os testes de superfície, renderização, eventos e atualização incremental rodam no executor host. A validação da integração usa o ABI e os helpers nativos.
- ZenithOS: os testes host-side exercitam o serviço de framebuffer, `GraphicsGetInfo` e `GraphicsPresent`.

A compilação completa do kernel e o boot QEMU validam a apresentação física fim a fim; o workflow gráfico isolado permanece como teste unitário do serviço e do ABI.

## Limites explícitos

A entrega fornece rasterização por software, apresentação direta ao framebuffer e entrada básica por teclado/mouse PS/2, incluindo PointerMove, PointerDown e PointerUp. Ela não declara um compositor completo, gerenciador de janelas, USB HID, multitouch, roda do mouse, aceleração de GPU, fontes vetoriais, shaping Unicode, layout responsivo por breakpoint ou rolagem física. Esses subsistemas exigem etapas posteriores do ZenithOS ou da Fase 3.
