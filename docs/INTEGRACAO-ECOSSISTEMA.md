# Integração do ecossistema Nebula

A integração de projeto com Nebula e NSL segue o contrato central em INTEGRACAO-NEBULA-NML-NSL, mantido no repositório Nebula.

## Responsabilidades

- Nebula é a linguagem de implementação e ferramenta de bootstrap dos compiladores.
- NML é a autoridade sobre estrutura, identidade dos elementos, árvore visual, layout, Signals, eventos e ciclo de vida.
- NSL é a autoridade sobre tokens, temas, regras, estados, adaptações e resolução visual.
- NSL emite Style-IR v2; NML valida a IR e a aplica antes do layout. NML não interpreta arquivos .nsl.

## Build coordenado

O CLI nativo exporta bindings estáveis em percurso pré-ordem:
- nml elements arquivo.nml: imprime NML-ELEMENT|id|tag|name, sem diretivas de importação ou declarações de recurso;
- nml resources arquivo.nml: imprime NML-RESOURCE|arquivo-origem|caminho-relativo para cada recurso declarado;
- nml check arquivo.nml: valida o documento e os imports;
- nml style-check arquivo.nml arquivo.nslir: valida a Style-IR e os IDs associados;
- nml render arquivo.nml arquivo.nslir 1280 800: calcula layout, rasteriza em CPU e emite imagem PPM P3 em stdout.

O comando composto nml build recebe o manifesto programa-base do NSL. Use - como nome de estilo para resolver apenas estilos globais, por tipo e regras que correspondam a cada seletor; um nome explícito também aplica a camada de estilo nomeado. O comando project-info expõe o arquivo NML, todos os arquivos visuais e os módulos carregados; o builder preserva esses caminhos no bundle e inclui os módulos NML importados que estejam dentro da raiz do projeto. Ele usa os bindings exportados pela NML e solicita ao compilador NSL uma Style-IR v2 para cada elemento. O mesclador tools/merge-style-ir.py reindexa nós e faixas de propriedades, preserva tabelas especializadas e remove duplicatas de registros globais. O resultado é validado novamente pela NML antes do empacotamento.

Exemplo:

    nml build projeto.nsl cartao build/app.nmlapp - 1280 800 paisagem 1000

O artefato .nmlapp é um arquivo tar.gz contendo:
- app.nml e todos os documentos NML importados, preservando caminhos relativos;
- todos os recursos declarados por `recurso`, `imagem`, `fonte` e `audio`, com caminhos relativos preservados;
- o arquivo NSL principal e todos os módulos importados, preservando caminhos relativos;
- app.nslir: Style-IR v2 combinada;
- manifest.json: metadados e viewport;
- preview.ppm: rasterização CPU estática.

O comando nsl dependencies expõe os caminhos canônicos carregados pelo module loader. O builder copia esses arquivos para o pacote e rejeita qualquer dependência que escape da raiz do projeto NSL. A CLI NML enumera os recursos por arquivo de origem; o builder resolve cada caminho em relação ao documento que o declarou, copia o arquivo e rejeita recursos inexistentes ou fora da raiz autorizada.

A forma recomendada é nml build projeto.nsl cartao saida.nmlapp; a forma direta com app.nml + visual.nsl continua disponível para projetos simples. A compilação coordenada não exige que o usuário final tenha Nebula instalado. Os binários NML e NSL são nativos; o builder requer Python 3 e tar para mesclar e empacotar.

## Execução e renderização

A API nml_zenithos_renderizar_arquivo(caminho_nml, caminho_style_ir) carrega o documento e a Style-IR, calcula o layout e apresenta o frame no framebuffer do ZenithOS. No host Linux, nml render fornece a saída PPM estática para inspeção e testes automatizados.

A API `nml_integrated_frame` coordena, por frame, o processamento de eventos/Signals, a aplicação da Style-IR v2, o layout reativo e a rasterização. `source/integrated_demo.nbx` demonstra a geração de estilos NSL para estados normal/pressionado, a entrega de um evento ao runtime NML e dois frames consecutivos. O preview PPM continua sendo estático; a API de frame não cria uma janela nem substitui o event loop e a captura de entrada do host.

## Style-IR

O leitor aceita Style-IR v1 e v2. O formato textual e as tabelas especializadas são definidos em Contrato-NSL. A NML valida o documento completo antes de aplicar qualquer propriedade e mantém o layout e renderer próprios.

## Limites atuais

O builder próprio `nml build` para Linux x86_64 gera um bundle de fontes + IR + preview, não um executável universal de aplicação. Em projetos Nebula, o modo `runtime=integrated` do orquestrador compila um executável nativo único que incorpora os módulos NML e NSL. A integração com o framebuffer ZenithOS permanece exposta por API, mas exige que o sistema hospede a chamada no processo gráfico. GPU e janela Linux nativa não são prometidas por este builder.

## Runtime integrado — Etapa 2

O módulo `source/nml_integrated_runtime.nbx` expõe `nml_integrated_frame`. Ele recebe uma instância NML preparada, o contexto reativo, o viewport, a Style-IR v2 vigente e o contexto gráfico compartilhado. O ciclo processa eventos e Signals, recalcula o layout com estilos, aplica propriedades reativas e escolhe entre redraw completo (quando o host sinaliza mudança de estilo/viewport) e atualização incremental (quando somente elementos reativos foram alterados).

O host Nebula mantém a lógica de aplicação e chama as APIs públicas NML para criar Signals, dependências, propriedades, handlers e eventos. A NSL expõe `nsl_runtime_emitir_style_ir_v2`, que resolve a cascata com a lista atual de estados e emite uma nova Style-IR v2. O host entrega essa IR ao frame NML; uma mudança de estado exige redraw completo para que todas as propriedades visuais e a geometria sejam recompostas.

A demonstração executável em `source/integrated_demo.nbx` usa as três linguagens: a lógica do fluxo está em Nebula, a árvore e a reatividade em NML, e os estilos/estados em NSL. O workflow `.github/workflows/integration-runtime.yml` compila os módulos e executa a aplicação como um único binário nativo. O teste verifica evento, atualização de Signal, alteração real de pixels por redraw incremental, troca de estado NSL com redraw completo, três frames e descarte dos recursos.

O backend de referência deste fluxo é a superfície de software NML, com armazenamento ARGB32 e renderer de texto/recursos já fornecido pela NML. O mesmo contexto gráfico mantém o registro de recursos entre frames. Não é criado um segundo motor de layout: a NML continua calculando a geometria. A apresentação de janela e o event loop específico de cada sistema operacional permanecem responsabilidades do host da plataforma; esta etapa fornece o ciclo integrado e verificável sem introduzir HTML, CSS ou navegador.
