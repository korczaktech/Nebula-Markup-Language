# Nebula Markup Language (NML)

NML é uma linguagem de marcação da Korczak Technologies para descrever interfaces e estruturas declarativas, com prioridade para interfaces nativas e ZenithOS.

**NML e Nebula são linguagens diferentes.** Nebula é a linguagem de programação mantida no repositório korczaktech/Nebula. NML é a linguagem de marcação deste repositório. A implementação de NML será escrita em Nebula, mas suas gramáticas e responsabilidades permanecem separadas.

## Princípios

- Implementação de NML integralmente em Nebula.
- Núcleo prioriza interfaces nativas.
- Layout determinístico.
- Reatividade baseada em Signals.
- HTML não é dependência do núcleo.
- Conversão para HTML5/CSS somente por importação e chamada explícitas da biblioteca web.

## Documentação

| Documento | Conteúdo |
|---|---|
| [Sintaxe NML](Sintaxe-NML.md) | Referência principal da sintaxe |
| [Gramática formal](Gramatica-Formal-NML.md) | Tokens, EBNF e desambiguação |
| [Especificação técnica](Especificacao-Tecnica-NML.md) | Semântica, tipos, escopos, reatividade e layout |
| [Arquitetura técnica](Arquitetura-Tecnica-NML.md) | Camadas e estratégia de implementação |
| [Diagnósticos e validação](Diagnosticos-e-Validacao-NML.md) | Códigos de erro e recuperação |
| [Plano de testes](Plano-de-Testes-NML.md) | Casos e critérios por fase |
| [Roadmap oficial](Roadmap-Oficial-NML.md) | Distribuição e critérios das três fases |

## Implementação

A implementação da Fase 1 está em `source/main.nbx`, escrita em Nebula e separada da linguagem NML. Ela fornece:

- lexer com comentários, strings, escapes, números e unidades;
- parser com AST hierárquica, posições de origem e tipo inferido;
- validação estrutural, tipos declarados e expressões;
- escopos e resolução de referências por identificador e caminho;
- registro de bibliotecas, funções e esquemas de elementos (fechados ou extensíveis);
- resolução recursiva de arquivos importados, aliases de módulos, detecção de ciclos e confinamento à raiz;
- verificação de dependências, ciclos e contratos de parâmetros de componentes;
- validação de caminhos relativos de recursos;
- diagnósticos com código, fase, severidade, arquivo e localização, além de limites de entrada e AST.

APIs principais: `nml_lexer_analisar`, `nml_parser_resultado`, `nml_analisar_sintaxe`, `nml_analisar`, `nml_analisar_arquivo` (inclui resolução de arquivos e aliases de importação), `nml_registrar_biblioteca`, `nml_registrar_funcao`, `nml_registrar_esquema_elemento`, `nml_registrar_tipo_propriedade_esquema` e `nml_definir_esquemas_fechados`, `nml_ir_compilar_resultado`, `nml_ir_validar`, `nml_ir_buscar_no`, `nml_ir_buscar_propriedade`, `nml_runtime_criar`, `nml_runtime_preparar`, `nml_runtime_descartar`, `nml_runtime_buscar_elemento`, `nml_runtime_contar_elementos` e consultas do runtime.

A Etapa 1 da Fase 2 implementa a IR, a conversão AST → IR, a árvore declarativa, identidade e origem dos nós, consulta de propriedades, validação estrutural, ciclo de vida individual dos elementos e instâncias isoladas do runtime. Layout, Signals, eventos e renderização gráfica continuam nas etapas seguintes.

## CI

O workflow instala o compilador Nebula pelo instalador oficial, sem fazer checkout do repositório Nebula. O backend C11 é usado somente para compilar e executar o programa de testes da implementação NML; não é backend de produto da NML.

**Fase 1 concluída (100%). Etapa 1 da Fase 2 concluída (25% da Fase 2).** A suíte automatizada valida a linguagem, a IR e o ciclo de vida inicial do runtime. Isso ainda não representa renderização gráfica nativa.
