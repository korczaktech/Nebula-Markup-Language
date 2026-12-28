# 04 — Roadmap mestre para a NML

## Premissas

As Fases 1, 2 e 3 do roadmap atual estão registradas como concluídas. Este documento propõe a evolução posterior. Não altera retroativamente os critérios das fases concluídas.

A sequência abaixo é uma proposta de arquitetura e prioridades. Cada fase deve ser aprovada, estimada e dividida em etapas próprias antes de começar. Não há estimativa de prazo nesta análise.

## Fase 4 — Estabilização arquitetural e NML Core 2

**Objetivo:** tornar a base segura para múltiplas compilações, instâncias e ferramentas.

Entregas:
- remover estado global do lexer, parser, validador e resolvedor;
- introduzir contexto explícito de compilação;
- separar `source/main.nbx` em módulos Nebula;
- definir contratos públicos e privados;
- especificar versionamento de IR e ABI;
- introduzir valores tipados e opcodes estáveis na IR;
- definir limites configuráveis e métricas de memória;
- melhorar recuperação sintática e diagnósticos múltiplos;
- criar testes de concorrência, isolamento e reentrância;
- manter compatibilidade com documentos e APIs da versão 1.0.

**Aceitação:** duas ou mais análises e instâncias independentes não compartilham estado acidental; a suíte v1 continua passando; o novo formato de IR possui migração e documentação.

## Fase 5 — Layout 2.0

**Objetivo:** transformar o layout determinístico inicial em um motor geral de interfaces.

Entregas:
- modelo Measure/Arrange;
- medição intrínseca real baseada em texto e conteúdo;
- Flexbox completo;
- Grid;
- constraints e posicionamento avançado;
- rolagem, clipping e viewport;
- virtualização de listas e coleções;
- adaptação por breakpoint e tamanho de contêiner;
- regras de overflow e conteúdo mínimo;
- cache e invalidação de layout;
- suíte de conformidade e testes diferenciais.

**Aceitação:** exemplos de layout complexos têm geometria determinística, comportamento documentado e testes comparáveis a motores de referência.

## Fase 6 — Texto, fontes e internacionalização

**Objetivo:** tornar qualquer interface NML utilizável em sistemas de escrita globais.

Entregas:
- integração de HarfBuzz, FreeType e ICU;
- fonte vetorial, fallback e fontes variáveis;
- shaping por script e idioma;
- bidi, segmentação e graphemes;
- quebra de linha e hifenização;
- métricas tipográficas e alinhamento de baseline;
- emoji e fontes coloridas;
- cache de glifos e shaping;
- testes com corpus multilíngue.

**Aceitação:** o mesmo documento é medido e renderizado corretamente para os scripts cobertos, sem depender de fonte bitmap fixa.

## Fase 7 — Renderer 2.0 e aceleração gráfica

**Objetivo:** evoluir do rasterizador inicial para um sistema de composição moderno.

Entregas:
- buffer ARGB/RGBA de 32 bits com stride explícito;
- alocação, pool e ciclo de vida de superfícies;
- display list/scene graph;
- clipping, transforms e composição;
- cantos arredondados reais, paths, curvas e antialiasing;
- imagens com filtros e escalas de qualidade;
- sombras, gradientes e filtros;
- cache e damage tracking correto;
- backend Skia;
- backend GPU por adaptador;
- Vulkan como alvo prioritário de GPU onde suportado;
- fallback CPU testado;
- diagnóstico de perda e recriação de dispositivo;
- captura de frame e profiling.

**Aceitação:** renderer mantém consistência visual entre CPU e GPU, respeita orçamento de frame e funciona em hardware sem aceleração.

## Fase 8 — Host multiplataforma e input

**Objetivo:** fazer aplicações NML rodarem como aplicações reais, não somente como frames enviados a um framebuffer.

Entregas:
- contrato de janela/superfície;
- event loop e relógio monotônico;
- apresentação contínua e sincronização vertical;
- Linux/Wayland;
- ZenithOS com event loop e input integrados;
- Windows e macOS por adaptadores;
- Android e iOS em etapa posterior;
- USB HID, multitouch, caneta, gamepad e teclado;
- foco, navegação por teclado, IME e clipboard;
- múltiplas janelas e monitores quando suportados;
- ciclo de vida de suspensão, retomada e encerramento.

**Aceitação:** uma aplicação interativa mantém seu ciclo de vida, recebe input e apresenta frames em cada plataforma declarada como suportada.

## Fase 9 — Componentes, formulários e navegação

**Objetivo:** reduzir drasticamente o código necessário para construir aplicações completas.

Entregas:
- componentes tipados, slots e composição;
- estado local e lifecycle;
- reconciliação por chave estável;
- controles nativos completos;
- formulários com validação de campo e cruzada;
- listas, tabelas, árvores, menus, diálogos e popovers;
- rotas, navegação, histórico e parâmetros;
- acessibilidade incorporada a cada componente;
- estados de loading, erro, vazio e sucesso;
- bibliotecas oficiais de componentes.

**Aceitação:** uma aplicação de produtividade real pode ser construída com componentes reutilizáveis, navegação e formulários sem código específico de backend gráfico.

## Fase 10 — Acessibilidade e experiência adaptativa

**Objetivo:** garantir que acessibilidade seja capacidade estrutural da linguagem.

Entregas:
- árvore semântica;
- nomes, papéis, estados, valores, relações e ações;
- APIs nativas de leitores de tela;
- navegação por teclado e foco visível;
- contraste e escala de texto;
- movimento reduzido;
- suporte a tecnologias assistivas;
- adaptação a tamanho, orientação, densidade e capacidade;
- auditoria automática e testes manuais;
- documentação para autores de componentes.

**Aceitação:** os componentes oficiais possuem contratos acessíveis e os exemplos passam pela matriz de testes de acessibilidade definida no projeto.

## Fase 11 — Mídia, animação e gráficos avançados

**Objetivo:** expandir o campo gráfico sem sobrecarregar o núcleo.

Entregas:
- animações declarativas com NSL;
- timelines e state machines;
- integração opcional com Rive;
- mídia de áudio e vídeo;
- imagens avançadas e SVG;
- canvas de desenho e paths;
- gráficos, diagramas e visualizações;
- módulo 3D opcional;
- processamento de imagem e recursos GPU sob permissões;
- decodificação assíncrona e cancelável.

**Aceitação:** módulos de mídia e gráficos avançados podem ser usados sem aumentar o núcleo mínimo quando não forem necessários.

## Fase 12 — Web dinâmica e ecossistema

**Objetivo:** oferecer uma saída web que preserve progressivamente mais comportamento, sem acoplar o core ao navegador.

Entregas:
- manter conversor estático atual;
- ampliar mapeamentos semânticos;
- backend web opcional;
- avaliar runtime WebAssembly;
- avaliar Canvas/WebGPU para renderização própria;
- acessibilidade web com HTML/ARIA;
- interoperabilidade com APIs web permitidas;
- package manager e repositório de módulos;
- versionamento semântico e compatibilidade;
- ferramentas de build e publicação.

**Aceitação:** o projeto escolhe explicitamente entre exportação estática e runtime web; nenhuma conversão promete comportamento que não foi implementado.

## Fase 13 — Ferramentas profissionais e ecossistema

**Objetivo:** tornar a NML produtiva em projetos grandes e sustentáveis.

Entregas:
- Language Server Protocol;
- autocomplete e navegação semântica;
- formatter oficial;
- refatorações;
- debugger de estado e eventos;
- inspector de árvore e layout;
- preview ao vivo e hot reload;
- profiler de CPU/GPU;
- inspector de acessibilidade;
- captura e comparação de frames;
- documentação interativa;
- templates, exemplos e catálogo de componentes;
- ferramentas de migração e diagnóstico.

**Aceitação:** desenvolvedores conseguem diagnosticar estrutura, layout, estado, renderização e acessibilidade sem depender de inspeção manual de pixels.

## Ordem crítica

A ordem recomendada é:

1. Fase 4: corrigir as fundações estruturais.
2. Fase 5: consolidar layout.
3. Fase 6: resolver texto antes de otimizar layout tipográfico.
4. Fase 7: renderer moderno.
5. Fase 8: host e input reais.
6. Fases 9 e 10: componentes e acessibilidade, com acessibilidade integrada desde a primeira versão de cada componente.
7. Fase 11: mídia e animação.
8. Fase 12: web dinâmica opcional.
9. Fase 13: ferramentas e ecossistema.

Acessibilidade, segurança e testes não devem esperar pela Fase 10; a Fase 10 formaliza e amplia uma obrigação que começa na Fase 4.

## Regra de conclusão de cada fase

Uma fase só pode ser marcada como concluída quando:
- implementação está no código Nebula ou em dependência aprovada por ADR;
- contrato e especificação foram atualizados;
- testes automatizados passam;
- testes negativos e de regressão passam;
- exemplo funcional comprova o recurso;
- documentação lista limites;
- benchmarks são publicados quando o recurso afeta desempenho;
- compatibilidade com os recursos anteriores foi verificada.
