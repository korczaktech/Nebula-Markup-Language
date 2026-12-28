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

**Status: Etapas 1, 2 e 3 concluídas — 75% da Fase 2.** Somente a Etapa 4 permanece pendente.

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

**Status: Concluída — 100% da etapa (75% acumulado da Fase 2).** Implementação em Nebula validada pelo GitHub Actions run #328, com análise semântica, geração do executor e execução da suíte terminando em `NML_TESTES_OK`.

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
