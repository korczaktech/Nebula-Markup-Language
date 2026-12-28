# 01 — Diagnóstico arquitetural da NML

**Data:** 28/12/2026  
**Escopo:** documentação normativa, `README.md`, `source/main.nbx`, documentação de renderização, reatividade, distribuição e integração.

## 1. Estado real do projeto

A NML já ultrapassou a fase de protótipo de gramática. O repositório descreve e implementa uma cadeia que parte de um documento NML, valida sua estrutura, gera uma IR, prepara uma instância, calcula layout, mantém estado reativo, rasteriza uma superfície ARGB32 e pode apresentar um frame no framebuffer do ZenithOS.

A Fase 3 também fornece módulos de biblioteca padrão e uma conversão explícita de estrutura estática para HTML5/CSS. A distribuição Linux atual fornece CLIs nativas, mas o bundle `.nmlapp` é um pacote de fontes, IR, manifesto e preview; não é um executável interativo universal.

É importante separar três afirmações:

- **Fase concluída:** os critérios definidos no roadmap foram atendidos.
- **Motor funcional:** a NML já consegue executar o caminho nativo implementado.
- **Maturidade competitiva:** ainda exige capacidades, qualidade, portabilidade e validação que não fazem parte dos critérios atuais.

A terceira afirmação não decorre automaticamente das duas primeiras.

## 2. Pontos fortes que devem ser preservados

### 2.1 Separação de responsabilidades

A arquitetura distingue a linguagem NML da linguagem Nebula que a implementa. O núcleo não depende de HTML e a conversão web exige importação e chamada explícitas de `nml.web`. Essa separação é correta e deve permanecer.

### 2.2 Pipeline compreensível

A sequência leitor → lexer → parser → AST → validação → resolução → IR → runtime → layout → backend nativo é coerente. A separação conceitual facilita testes e substituição de implementações internas.

### 2.3 IR independente da plataforma

A IR preserva identidade, hierarquia, tipos declarados/inferidos, origem e intervalos de fonte. A validação de estrutura e IDs é uma base adequada para versões futuras.

### 2.4 Layout determinístico

O uso de medidas inteiras em milipontos lógicos e a preocupação com overflow são decisões úteis para repetibilidade, testes e ambientes freestanding.

### 2.5 Reatividade incremental

O runtime já possui Signals, dependências, detecção de ciclos, coalescência de alterações, fila de eventos, handlers e descarte de contexto. Isso é uma base melhor do que acoplar toda a interface a um ciclo de renderização monolítico.

### 2.6 Segurança inicial

O resolvedor confina importações e recursos à raiz autorizada, rejeita traversal e ciclos de importação, limita entrada e profundidade e não executa strings como código. Esses princípios devem ser ampliados, não removidos.

## 3. Problemas estruturais prioritários

### P0 — Estado global e falta de reentrância

Em `source/main.nbx`, o lexer mantém estado global a partir da linha 333; o parser, a partir da linha 653; e o validador/resolvedor, a partir da linha 1172. A inspeção identificou 27 declarações globais relacionadas ao processamento e registro de NML.

Isso significa que uma análise pode sobrescrever o estado usado por outra análise. Mesmo que a CLI atual execute uma tarefa por vez, essa estrutura dificulta:

- compilar documentos em paralelo;
- abrir vários projetos no mesmo processo;
- executar imports aninhados com isolamento formal;
- hospedar múltiplas instâncias independentes;
- usar a NML em IDEs, servidores de linguagem ou ferramentas de build concorrentes.

**Direção:** criar contextos explícitos por compilação, contendo lexer, parser, diagnósticos, escopos, tabelas de símbolos, módulos, esquemas e cache. Funções internas devem receber e devolver esses contextos; o estado global deve desaparecer gradualmente.

### P0 — Renderer de software não é um motor gráfico moderno

A superfície `NmlGraphicsSurface` usa `lista_u64` para guardar pixels, embora o formato seja ARGB32. O limite atual de 16.777.216 pixels pode representar pelo menos 128 MiB somente para o conteúdo bruto de uma superfície, antes do custo da lista e de outras estruturas.

A criação da superfície acrescenta pixels individualmente. A rasterização de retângulos percorre cada pixel e chama a rotina de escrita de pixel. A clonagem também copia pixel por pixel. Esse desenho é simples para um primeiro renderer e para testes, mas não escala como arquitetura principal para animações, imagens grandes, múltiplas janelas e alta taxa de atualização.

**Direção:** buffer contíguo de 32 bits, stride explícito, alocação controlada, operações por bloco/tile, cache de recursos, superfícies reutilizáveis e backend GPU opcional. Manter o rasterizador CPU como fallback e referência de conformidade.

### P0 — Tipografia insuficiente para uma linguagem gráfica global

O renderer usa glifos bitmap 5×7, com avanço fixo 6×8. O layout mede texto por avanço fixo e o renderer percorre o conteúdo por bytes. A documentação já reconhece que não há shaping, fontes vetoriais, ligaduras ou métricas Unicode completas.

Consequências:
- idiomas com escrita complexa não são compostos corretamente;
- árabe e outros sistemas RTL não têm algoritmo bidi completo;
- emoji, sequências combinadas e fontes coloridas não são tratados como um sistema tipográfico real;
- quebras de linha e medidas não refletem as métricas da fonte;
- tamanho, peso, variações e fallback de fontes não têm uma base robusta.

**Direção:** criar uma camada de texto independente do renderer, com segmentação Unicode, bidi, shaping, seleção de fontes, medição, quebra de linha e rasterização de glifos. HarfBuzz, FreeType e ICU são candidatos fortes para os motores internos.

### P0 — Layout ainda não cobre layouts modernos gerais

O motor implementa fluxos horizontal, vertical e sobreposição, medidas, limites, proporções, margens, preenchimento, alinhamento e distribuição. O próprio roadmap registra que rolagem efetiva e breakpoints responsivos estão fora do escopo atual.

Não há evidência no código consultado de um sistema completo de Grid, Flexbox, posicionamento avançado, layout adaptativo por contêiner, virtualização ou rolagem real.

**Direção:** evoluir o layout em etapas explícitas: medição intrínseca real, Flexbox, Grid, constraints, rolagem, virtualização e adaptação responsiva. Não adicionar propriedades sem definir regras de resolução, precedência, medição e testes de conformidade.

### P0 — Reatividade não é ainda um sistema de UI completo

Os valores de Signals e propriedades reativas são armazenados como texto. Os handlers atuais possuem ações predefinidas, como definir um Signal ou usar o payload. Isso é suficiente para um primeiro protocolo, mas limita validação estática, operações tipadas, composição e integração sofisticada.

Além disso, `nml_graphics_layout_reativo` aplica propriedades à árvore de caixas já calculada. Esse caminho não executa novamente o algoritmo de layout. Portanto, alterações de propriedades que deveriam afetar geometria precisam de um contrato explícito de invalidação e recálculo; não se deve presumir que todo estado reativo já atualize qualquer tipo de propriedade corretamente.

**Direção:** valores tipados, grafo de dependências explícito, transações por frame, scheduler, distinção entre invalidação de pintura, layout, texto e recursos, além de reconciliação por chave estável.

### P0 — Acessibilidade não é uma camada de primeira classe implementada

A especificação menciona rótulo, descrição e papel, mas a implementação examinada não apresenta um subsistema de árvore de acessibilidade, foco semântico ou mapeamento para APIs nativas. O termo de acessibilidade também não aparece no código-fonte principal consultado.

Uma interface desenhada em pixels não é automaticamente acessível. Leitores de tela precisam de uma árvore semântica, nomes, papéis, estados, relações, ordem de navegação, ações e notificações de mudança.

**Direção:** tornar a árvore de acessibilidade parte do modelo de runtime e criar adaptadores para as APIs dos sistemas operacionais. No destino web, gerar semântica e mapeamentos compatíveis com WAI-ARIA e WCAG.

## 4. Limitações funcionais identificadas

| Área | Estado observado | Próxima capacidade necessária |
|---|---|---|
| Texto | Bitmap 5×7, ASCII básico | Unicode, shaping, fontes vetoriais, métricas e fallback |
| Layout | Horizontal, vertical, sobreposição | Flexbox, Grid, constraints, rolagem e virtualização |
| Responsividade | Viewport informado ao layout | Breakpoints, container queries e adaptação por capacidade |
| Renderização | Software ARGB32 | Skia/GPU, composição, antialiasing e cache |
| Cantos arredondados | Propriedade transportada na árvore | Rasterização real de raio e clipping coerente |
| Input | Eventos normalizados e caminho PS/2 inicial | USB HID, multitouch, IME, gestos e foco completo |
| Acessibilidade | Semântica descrita parcialmente | Árvore acessível e adaptadores nativos |
| Janelas | Framebuffer ZenithOS e preview estático Linux | Window host, event loop, múltiplas janelas e lifecycle |
| Mídia | Recursos gráficos registrados pelo host | Decodificadores, vídeo, áudio, streaming e cache |
| Web | Conversão estática | Runtime web opcional para comportamento dinâmico |
| Componentes | Declaração, parâmetros e validação | Slots, composição, lifecycle, estado local e reconciliação |
| Diagnósticos | Parser fail-fast | Recuperação sintática e múltiplos diagnósticos úteis à IDE |

Observação sobre cantos arredondados: `corner_radius` é carregado da IR para o modelo de layout, mas a rotina de desenho consultada não o utiliza para rasterizar cantos. A presença da propriedade na árvore não prova suporte visual.

## 5. Organização do código

A implementação principal está concentrada em `source/main.nbx`, com aproximadamente 8.978 linhas e 252 declarações de funções no snapshot consultado. Essa concentração aumenta o custo de navegação, revisão, teste isolado e evolução paralela.

**Direção:** separar módulos Nebula por responsabilidade, preservando uma API pública pequena e estável. A divisão física não deve criar dependências circulares nem obrigar o usuário final a instalar Nebula para executar os binários distribuídos.

Uma organização lógica possível:

- `source/lexer/`
- `source/parser/`
- `source/ast/`
- `source/semantic/`
- `source/modules/`
- `source/ir/`
- `source/runtime/`
- `source/reactivity/`
- `source/layout/`
- `source/text/`
- `source/graphics/`
- `source/accessibility/`
- `source/platform/`
- `source/stdlib/`
- `tests/`

## 6. IR e representação de dados

A IR atual usa strings para `kind`, `opcode`, tipos e valores; sua árvore contém listas recursivas de filhos e também IDs de pai. O modelo é legível e funcional, mas pode se tornar caro para grandes árvores, cache e passagem repetida.

**Direção para IR v2:**
- valores discriminados por tipo, não apenas texto;
- opcodes estáveis e versionados;
- tabela plana de nós em arena, com índices de filhos;
- tabela de strings internadas;
- referências a recursos por handle;
- spans de origem preservados;
- identidade semântica separada do índice de armazenamento;
- compatibilidade declarada entre versões.

Uma IR plana não é obrigatória se benchmarks provarem que a árvore atual escala; ela é uma hipótese de arquitetura a validar, não uma reescrita automática.

## 7. Lacunas entre especificação, implementação e produto

O repositório contém uma especificação ambiciosa e um motor inicial. Antes de declarar uma capacidade como concluída, deve existir uma cadeia de evidências:

1. sintaxe formal;
2. validação semântica;
3. representação na IR;
4. comportamento no runtime;
5. comportamento nos backends suportados;
6. testes automatizados;
7. exemplo funcional;
8. documentação de limites.

A propriedade declarada não deve ser confundida com uma capacidade entregue. Isso se aplica especialmente a acessibilidade, rolagem, animações, componentes, navegação, vídeo, áudio, responsividade e integração com o sistema operacional.

## 8. Roadmaps e escopo

O roadmap oficial distribui o projeto em três fases principais: Fundação, Motor Nativo e Biblioteca/ Ecossistema. O documento detalhado da Fase 2 divide a própria Fase 2 em quatro etapas de 25% cada. Essas porcentagens não são contraditórias se o denominador ficar explícito: 25% de cada Fase 2, e não 25% do projeto inteiro.

O roadmap de integração Nebula + NML + NSL é outro plano, com duas etapas de 50%. Ele não deve ser misturado ao roadmap independente da NML. Recomenda-se que os documentos indiquem claramente qual plano é fonte de verdade para cada entrega.

## 9. Diagnóstico final

A NML tem uma base promissora e uma separação arquitetural correta em alto nível. O maior risco não é falta de palavras-chave ou de elementos visuais; é ampliar o catálogo antes de consolidar os subsistemas que tornam cada elemento confiável.

A prioridade deve ser: reentrância e modularidade, dados tipados, layout completo, texto universal, acessibilidade, renderização acelerada e host multiplataforma. Depois disso, a expansão de componentes, mídia, animação e ecossistema terá uma fundação sustentável.
