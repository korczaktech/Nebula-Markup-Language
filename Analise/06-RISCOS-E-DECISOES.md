# 06 — Registro de riscos e decisões arquiteturais

## 1. Registro de riscos

| ID | Risco | Severidade | Mitigação |
|---|---|---|---|
| R-01 | Estado global impede reentrância e concorrência | Crítica | Contextos explícitos por compilação e instância |
| R-02 | Monólito dificulta manutenção e evolução | Alta | Modularização gradual, sem reescrita total |
| R-03 | Buffer de pixels e rasterização escalam mal | Crítica | Buffer 32-bit, operações por bloco e GPU |
| R-04 | Texto limitado compromete suporte global | Crítica | HarfBuzz, FreeType, ICU e corpus multilíngue |
| R-05 | Layout incompleto limita aplicações reais | Alta | Flexbox, Grid, rolagem, virtualização e testes |
| R-06 | Reatividade textual e pouco tipada | Alta | Valores tipados e scheduler transacional |
| R-07 | Acessibilidade sem árvore semântica | Crítica | Subsistema acessível e adaptadores nativos |
| R-08 | Host Linux/desktop não é aplicação interativa completa | Alta | Window host e event loop por plataforma |
| R-09 | Dependências externas quebram a regra de implementação | Alta | ADR sobre FFI, código próprio e bibliotecas permitidas |
| R-10 | Adoção de muitas tecnologias aumenta binário e manutenção | Alta | Módulos opcionais e matriz de capacidade |
| R-11 | Roadmaps e documentos podem divergir | Média | Fonte de verdade e revisão documental por release |
| R-12 | Declarar recursos pelo nome sem implementação real | Alta | Critério sintaxe → IR → runtime → backend → teste |

## 2. Decisões arquiteturais propostas

### ADR-001 — Nebula permanece a linguagem de implementação

**Decisão:** manter compilador, parser, runtime e módulos próprios NML escritos em Nebula.

**Consequência:** bibliotecas externas são dependências internas acessadas por adaptadores; a lógica própria da NML não migra para Rust, C++ ou outra linguagem sem revisão explícita desta decisão.

### ADR-002 — HTML permanece backend opcional

**Decisão:** o núcleo NML não depende de HTML, CSS, DOM ou navegador.

**Consequência:** o conversor estático continua separado. Um runtime web dinâmico pode existir futuramente como backend explicitamente opt-in.

### ADR-003 — NML e NSL mantêm fronteira clara

**Decisão:** NML controla estrutura, semântica, identidade, layout, ciclo de vida, interação e árvore visual. NSL controla temas, tokens, regras visuais, animações e estados de apresentação.

**Consequência:** não criar um segundo parser de NSL dentro da NML nem duplicar a cascata de estilos.

### ADR-004 — IR é contrato versionado

**Decisão:** evoluir para uma IR tipada, versionada e independente de plataforma.

**Consequência:** cada mudança incompatível exige versão, migração, testes de compatibilidade e diagnóstico claro.

### ADR-005 — GPU é opcional e encapsulada

**Decisão:** oferecer backend GPU moderno, mantendo renderer CPU de referência.

**Consequência:** nenhum documento NML básico depende de Vulkan, Skia ou de uma GPU específica.

### ADR-006 — Acessibilidade é parte do runtime

**Decisão:** árvore semântica e integração com tecnologias assistivas são capacidades do runtime, não um complemento de exportação web.

**Consequência:** todo componente oficial terá contrato de acessibilidade e testes correspondentes.

### ADR-007 — Identidade de runtime é estável

**Decisão:** separar IDs de compilação, identidade lógica de componente e handles de recurso.

**Consequência:** listas dinâmicas, componentes e atualizações não dependem somente da posição de um nó na árvore.

### ADR-008 — Dependências grandes são modulares

**Decisão:** vídeo, animação especializada, GPU e recursos avançados podem ser módulos opcionais.

**Consequência:** o binário mínimo da NML permanece utilizável em ZenithOS e em hardware limitado.

## 3. Regras para adoção de bibliotecas

Toda biblioteca proposta deve responder:
- Qual problema resolve?
- Qual camada é responsável por ela?
- Qual API interna a encapsula?
- Como funciona sem essa dependência?
- Qual licença e obrigação de distribuição possui?
- Qual o custo de memória e tamanho?
- Funciona em ZenithOS ou exige host completo?
- Como é atualizada e corrigida?
- Como é testada?
- O que acontece quando a biblioteca falha?

A dependência não pode vazar tipos privados para a API pública NML.

## 4. Estratégia de migração

Não substituir todos os subsistemas em uma única mudança.

1. Criar testes de caracterização para o comportamento atual.
2. Definir interfaces internas e contratos de dados.
3. Implementar a nova camada ao lado da atual.
4. Comparar resultados em testes e benchmarks.
5. Migrar uma responsabilidade por vez.
6. manter compatibilidade temporária quando necessário.
7. remover o caminho antigo somente após evidência suficiente.

## 5. Política de qualidade

- Nenhuma fase é concluída apenas porque o código compila.
- Nenhum recurso é anunciado apenas porque existe uma propriedade ou palavra na gramática.
- Toda API pública deve ter contrato e testes.
- Todo backend declara suas capacidades.
- Toda limitação relevante deve ser documentada.
- Mudanças na IR, ABI ou arquivos de projeto exigem testes de regressão.
- A CI deve executar testes de linguagem, runtime, layout, texto, renderer, acessibilidade e integração conforme a fase.
- O roadmap de NML independente e o roadmap de integração Nebula + NML + NSL permanecem documentos separados.

## 6. Resultado esperado

Com essas decisões, a NML pode evoluir sem perder sua identidade: uma linguagem gráfica declarativa, nativa por princípio, com integração profunda ao ecossistema Nebula, estilização especializada via NSL e backends capazes de atender plataformas distintas.

O maior diferencial não deve ser uma lista gigantesca de elementos. Deve ser a combinação de simplicidade de autoria, rigor semântico, qualidade visual, acessibilidade, desempenho e liberdade de plataforma.
