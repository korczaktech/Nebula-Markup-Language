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

**Status: Etapas 1 e 2 concluídas — 50% da Fase 2.** As etapas 3 e 4 permanecem pendentes.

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

**Status: Concluída — 100% da etapa (50% acumulado da Fase 2).**

- catálogo inicial de elementos visuais nativos;
- árvore visual derivada da IR;
- conversão IR → modelo de layout;
- geometria em milipontos lógicos, sem ponto flutuante;
- dimensões dp, px e percentual;
- dimensões automáticas e limites mínimo/máximo;
- proporções para dimensões automáticas;
- posições relativas por deslocamento x/y;
- margens e preenchimentos uniformes;
- fluxos horizontal, vertical e sobreposição;
- alinhamento, distribuição e espaçamento;
- propagação herdada de alinhamento, distribuição e espaçamento;
- cálculo determinístico de caixas e coordenadas;
- suporte a múltiplos elementos visuais no nível da raiz do documento;
- validação de unidades e proporções, com rejeição de especificações inválidas;
- cálculo de dimensões automáticas pela medição intrínseca da árvore;
- proteção contra underflow quando margem/preenchimento excedem a caixa disponível;
- diagnósticos e testes LAY-001 a LAY-016.

Critério atendido: a IR de uma interface pode ser convertida em uma árvore visual e receber geometria determinística para um viewport, independentemente de renderização gráfica.

### Etapa 3 — Reatividade e eventos (25% da Fase 2)

Pendente.

### Etapa 4 — Renderização nativa e ZenithOS (25% da Fase 2)

Pendente.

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

Entregas:
- biblioteca padrão oficial;
- biblioteca de conversão NML para HTML;
- geração HTML5 e CSS;
- importação e chamada explícitas dos recursos web;
- geração de artefatos estáticos;
- compatibilidade com GitHub Pages;
- testes completos de integração;
- documentação oficial;
- estabilização e versão inicial.

Critério: NML funcional no ambiente nativo e capaz de gerar artefatos web por meio da biblioteca padrão explicitamente chamada.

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
