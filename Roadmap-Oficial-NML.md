# Roadmap Oficial — Nebula Markup Language (NML)

Korczak Technologies

**Princípio central:** NML é uma linguagem de marcação implementada integralmente em Nebula, prioritariamente voltada a interfaces nativas, especialmente ZenithOS. Nebula e NML são linguagens diferentes.

## Distribuição

- Fase 1 — Fundação da linguagem: 33,33%.
- Fase 2 — Motor de interface nativa: 33,33%.
- Fase 3 — Biblioteca padrão e ecossistema: 33,34%.

## Fase 1 — Fundação da linguagem (33,33%)

**Status: Concluída — 100%.**

Implementação concluída em 28/12/2026. O critério de aceitação foi atendido: o parser interpreta e valida a gramática NML, e a suíte automatizada cobre os exemplos normativos e casos inválidos. A execução verificada está no GitHub Actions da NML (run #193).

Entregas:
- gramática formal normativa;
- estrutura de documentos NML;
- elementos, propriedades e tipos declarados;
- hierarquia e escopos;
- lexer, parser e AST;
- validação sintática e semântica, com esquemas fechados e extensíveis;
- resolução de referências, importações e aliases de módulos;
- diagnósticos com localização e códigos estáveis;
- testes de conformidade;
- integração com o ecossistema Nebula.

Critério: interpretar e validar documentos NML de acordo com a especificação.

## Fase 2 — Motor de interface nativa (33,33%)

**Status: Etapas 1, 2, 3 e 4 concluídas — 100% da Fase 2.** O motor nativo possui IR, layout, reatividade, rasterização e contrato de apresentação no ZenithOS.

### Etapa 1 — Fundação do runtime (25% da Fase 2)

- IR independente de plataforma, sem HTML/DOM;
- conversão recursiva AST → IR com IDs determinísticos em pré-ordem;
- preservação de tipos, valores, arquivo e intervalos de origem;
- validação estrutural, identidade única, relação pai-filho e limites;
- consultas por identidade e propriedades;
- instâncias declarativas com contextos independentes;
- ciclo de vida created → prepared → disposed para a instância e para cada elemento;
- testes de conversão, validação, consultas, isolamento e descarte.

Critério atendido: documentos semanticamente válidos são convertidos em árvores IR consistentes e podem ser preparados em instâncias isoladas, sem layout ou renderização.

### Etapa 2 — Elementos visuais e layout (25% da Fase 2)

**Status: Concluída — 100% da etapa (50% acumulado da Fase 2).** Implementação reforçada e validada em 28/12/2026; GitHub Actions run #318 executou a análise semântica, gerou o executor e terminou com \`NML_TESTES_OK\`.

- catálogo inicial com 15 elementos visuais nativos;
- árvore visual derivada da IR, preservando hierarquia, ordem e todos os elementos do primeiro nível;
- conversão IR → modelo de layout com preservação de todas as propriedades visuais;
- validação de identidade única, relações pai-filho e profundidade máxima de 512 níveis;
- geometria inteira em milipontos lógicos, sem ponto flutuante;
- dimensões dp, px e percentuais, com precisão de até três casas decimais;
- dimensões automáticas por medição intrínseca da árvore;
- limites mínimo/máximo, com diagnóstico para intervalos inconsistentes;
- proporção numérica sem unidade, resolvida nos dois sentidos quando uma dimensão é automática;
- margens e preenchimentos uniformes, inclusive percentuais;
- espaçamento entre filhos e referências percentuais relativas ao container;
- deslocamentos locais x/y, inclusive percentuais relativos à área interna do pai;
- fluxos horizontal, vertical e sobreposição;
- alinhamento início, centro, fim e esticar;
- distribuição início, centro, fim e espaço entre;
- herança de alinhamento, distribuição e espaçamento, preservando valores explícitos;
- esticamento que respeita limites mínimo/máximo dos filhos;
- cálculo determinístico de caixas, áreas de conteúdo e coordenadas;
- aritmética limitada e protegida contra overflow/underflow, com diagnósticos NML-LAY-010 e NML-LAY-011;
- diagnósticos NML-LAY-001 a NML-LAY-011;
- suíte de conformidade ampliada de LAY-001 a LAY-030.

Critério atendido: a IR de uma interface é convertida em uma árvore visual e recebe geometria determinística completa para o viewport informado, independentemente de renderização gráfica. A etapa não rasteriza pixels nem calcula métricas reais de glifos; também não implementa rolagem efetiva ou breakpoints responsivos, que permanecem fora de seu escopo. O C11 é usado exclusivamente como harness de execução dos testes, nunca como backend ou renderer de produto da NML.

### Etapa 3 — Reatividade e eventos (25% da Fase 2)

**Status: Concluída — 100% da etapa (75% acumulado da Fase 2).** Implementação em Nebula validada pelo GitHub Actions run #341, com análise semântica, geração do executor e execução da suíte terminando em `NML_TESTES_OK`.

- contexto reativo isolado, vinculado a uma instância de runtime preparada;
- Signals identificados por ID e nome, com valor, versão e ciclo de vida;
- propriedades reativas vinculadas a elementos da árvore visual;
- dependências Signal → Signal e Signal → propriedade;
- detecção de ciclos no grafo de dependências e rejeição de dependências circulares;
- detecção de alteração real, sem invalidar quando o valor permanece igual;
- propagação de valores para Signals derivados e propriedades dependentes;
- atualização incremental por propriedades e elementos efetivamente afetados;
- valores pendentes agrupados até o ciclo de atualização, com coalescência de alterações intermediárias;
- contexto somente leitura, com bloqueio explícito de escritas;
- fila ordenada de eventos, payloads e handlers registrados;
- propagação de eventos pela hierarquia de ancestrais visuais;
- ciclo de atualização que processa eventos, aplica propriedades pendentes e limpa as filas de invalidação;
- ciclo de vida dos Signals e handlers associado ao descarte do contexto reativo;
- diagnósticos NML-SIG e NML-EVT para contexto, Signals, dependências, escrita e eventos;
- testes de criação, dependências, ciclos, atualização incremental, coalescência, somente leitura, eventos, propagação e descarte.

Critério atendido: alterações de estado invalidam somente os destinos dependentes; eventos são encaminhados aos handlers da hierarquia visual; propriedades pendentes são aplicadas em um ciclo de atualização controlado, sem renderização gráfica ou dependência de HTML.

### Etapa 4 — Renderização nativa e ZenithOS (25% da Fase 2)

**Status: Concluída — 100% da etapa (100% acumulado da Fase 2).** Implementação em Nebula validada pelo GitHub Actions run #376, com análise semântica, geração do executor e execução da suíte terminando em `NML_TESTES_OK`. O contrato de framebuffer e a syscall de apresentação do ZenithOS foram compilados e testados pelo workflow Graphics ABI Tests.

- superfície ARGB32 em buffer de pixels, com dimensões físicas e lógicas independentes;
- limites de dimensão e quantidade de pixels, mapeamento lógico/físico e clipping;
- rasterização por software de janelas, painéis, cartões, botões, campos e separadores;
- atlas bitmap 5×7 para letras ASCII, dígitos e pontuação básica;
- cores hexadecimais, opacidade e composição alfa inteira;
- desenho de imagens registradas com escala por vizinho mais próximo;
- gerenciador de recursos com registro, validação, descarte individual e descarte do contexto;
- composição determinística em ordem visual e hit testing em ordem inversa;
- conversão de eventos de ponteiro e teclado em eventos reativos;
- aplicação de propriedades reativas ao modelo visual e redesenho incremental por regiões invalidadas;
- adaptação de frames aos formatos GOP RGB/BGR de 32 bits;
- contrato versionado `NmlZenithOSFrame` compatível com `FrameRequest` do ZenithOS;
- inicialização opcional do serviço de framebuffer a partir de `BootInfo.framebuffer`;
- syscall `GraphicsPresent` número 15, ABI 1.3, com validação do processo, dimensões, stride, formato e buffers de usuário;
- cópia de frames em blocos limitados para o framebuffer sem expor o endereço físico ao processo;
- API de user space `zenith::user::graphics::present`;
- fixture de aplicação real e testes de rasterização, recursos, interação, atualização incremental e descarte;
- testes host-side do framebuffer e da syscall no repositório ZenithOS.

Critério atendido: uma aplicação NML é analisada, convertida em IR e layout, rasterizada em uma superfície nativa, atualizada por eventos/Signals e exportada em um frame aceito pelo contrato de apresentação do ZenithOS. O núcleo não gera nem depende de HTML.

Limites explícitos: o renderer atual é por software; não há compositor completo, gerenciador de janelas, aceleração GPU, drivers físicos de teclado/mouse, shaping tipográfico, fontes vetoriais ou suporte a bitmasks GOP arbitrárias. O ZenithOS recebe eventos normalizados do hospedeiro nesta etapa. O build completo do kernel ainda tem um erro AML independente em `kernel/power/acpi.cpp`; os módulos gráficos, syscall, kernel core e testes específicos são compilados isoladamente no workflow Graphics ABI Tests.

Entregas globais da Fase 2:
- representação intermediária;
- runtime declarativo;
- elementos visuais;
- layout determinístico;
- hierarquia visual;
- estados e Signals;
- eventos e atualização incremental;
- recursos e ciclo de vida;
- integração com ZenithOS;
- renderização nativa sem HTML.

Critério: construir e executar interfaces nativas funcionais utilizando NML.

## Fase 3 — Biblioteca padrão e ecossistema (33,34%)

**Status: Concluída — 100%.** Implementação e validação concluídas em 28/12/2026. A execução de aceitação está verde no GitHub Actions (run [#52290790933](https://github.com/korczaktech/Nebula-Markup-Language/actions/runs/52290790933)).

Entregas:
- catálogo oficial versionado e registro idempotente dos módulos;
- módulos de texto, cores e resolução segura de recursos;
- biblioteca web opcional com importação e chamada explícitas;
- geração HTML5 e CSS separados, com escaping e validação de valores;
- gravação de `index.html` e `nml.css`;
- exemplo estático e workflow manual de publicação no GitHub Pages;
- testes automatizados de segurança, determinismo, integração e geração real de artefatos;
- documentação da biblioteca, APIs, mapeamentos e limites de conversão;
- versão inicial da biblioteca padrão: `1.0.0`, registrada em `VERSION` e `CHANGELOG.md`.

Critério atendido: o núcleo e o runtime nativos permanecem independentes de HTML; artefatos web são gerados somente quando a aplicação importa `nml.web` e chama explicitamente a API de conversão.

## Regras arquiteturais permanentes

- Implementação integralmente em Nebula.
- A gramática NML não é a gramática da linguagem Nebula.
- HTML não será dependência do núcleo NML.
- Foco principal em ZenithOS e aplicações nativas.
- Layout determinístico.
- Reatividade baseada em Signals.
- Conversão HTML somente mediante importação e chamada explícita da biblioteca web.
- Biblioteca web não é requisito do backend nativo.

## Sequência

Concluir integralmente a Fase 1 antes da Fase 2 e a Fase 2 antes da Fase 3. Cada fase terá testes automatizados, exemplos de aceitação e critérios objetivos.
