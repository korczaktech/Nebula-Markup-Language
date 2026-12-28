# Nebula Markup Language (NML)

NML é uma linguagem de marcação da Korczak Technologies para descrever interfaces e estruturas declarativas, com prioridade para interfaces nativas e ZenithOS.

**NML e Nebula são linguagens diferentes.** Nebula é a linguagem de programação mantida no repositório korczaktech/Nebula. NML é a linguagem de marcação deste repositório. A implementação de NML é escrita em Nebula, mas suas gramáticas e responsabilidades permanecem separadas.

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
| [Reatividade e eventos](Reatividade-e-Eventos-NML.md) | Signals, dependências, ciclo de atualização e handlers |
| [Roadmap oficial](Roadmap-Oficial-NML.md) | Distribuição e critérios das três fases |

## Implementação

A implementação da NML está em `source/main.nbx`, escrita em Nebula e separada da linguagem NML. Ela reúne a fundação da linguagem e as três primeiras etapas do motor nativo. Ela fornece:

- lexer com comentários, strings, escapes, números e unidades;
- parser com AST hierárquica, posições de origem e tipo inferido;
- validação estrutural, tipos declarados e expressões;
- escopos e resolução de referências por identificador e caminho;
- registro de bibliotecas, funções e esquemas de elementos (fechados ou extensíveis);
- resolução recursiva de arquivos importados, aliases de módulos, detecção de ciclos e confinamento à raiz;
- verificação de dependências, ciclos e contratos de parâmetros de componentes;
- validação de caminhos relativos de recursos;
- diagnósticos com código, fase, severidade, arquivo e localização, além de limites de entrada e AST.

APIs principais: `nml_lexer_analisar`, `nml_parser_resultado`, `nml_analisar_sintaxe`, `nml_analisar`, `nml_analisar_arquivo`, registro de bibliotecas, funções e esquemas, `nml_ir_compilar_resultado`, `nml_ir_validar`, consultas da IR, `nml_runtime_criar`, `nml_runtime_preparar`, `nml_runtime_descartar`, `nml_reactive_contexto_criar`, `nml_reactive_sinal_criar`, `nml_reactive_sinal_ler`, `nml_reactive_sinal_definir`, `nml_reactive_dependencia_adicionar`, `nml_reactive_propriedade_registrar`, `nml_reactive_evento_emitir`, `nml_reactive_handler_registrar`, `nml_reactive_eventos_processar`, `nml_reactive_atualizar` e `nml_reactive_descartar`.

As Etapas 1, 2 e 3 da Fase 2 implementam a IR e o runtime declarativo, a árvore visual com layout determinístico, Signals, estados, dependências reativas, eventos, handlers, atualização incremental e ciclo de vida dos recursos reativos. A Etapa 4 permanece responsável pela renderização gráfica nativa e integração com ZenithOS.

## CI

O workflow instala o compilador Nebula pelo instalador oficial, sem fazer checkout do repositório Nebula. O backend C11 é usado somente para compilar e executar o programa de testes da implementação NML; não é backend de produto da NML.

**Fase 1 concluída (100%). Etapas 1, 2 e 3 da Fase 2 concluídas (75% da Fase 2).** A suíte automatizada valida a linguagem, a IR, o layout determinístico e o runtime reativo. A renderização gráfica nativa ainda depende da Etapa 4.
