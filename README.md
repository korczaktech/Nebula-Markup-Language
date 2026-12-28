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
| [Reatividade e eventos](Reatividade-e-Eventos-NML.md) | Signals, dependências, ciclo de atualização e handlers |\n| [Renderização nativa e ZenithOS](Renderizacao-Nativa-e-ZenithOS-NML.md) | Rasterização, recursos, entrada e ABI de framebuffer |
| [Roadmap oficial](Roadmap-Oficial-NML.md) | Distribuição e critérios das três fases |

## Implementação

A implementação da NML está em `source/main.nbx`, escrita em Nebula e separada da linguagem NML. Ela reúne a fundação da linguagem e as quatro etapas do motor nativo. Ela fornece:

- lexer com comentários, strings, escapes, números e unidades;
- parser com AST hierárquica, posições de origem e tipo inferido;
- validação estrutural, tipos declarados e expressões;
- escopos e resolução de referências por identificador e caminho;
- registro de bibliotecas, funções e esquemas de elementos (fechados ou extensíveis);
- resolução recursiva de arquivos importados, aliases de módulos, detecção de ciclos e confinamento à raiz;
- verificação de dependências, ciclos e contratos de parâmetros de componentes;
- validação de caminhos relativos de recursos;
- diagnósticos com código, fase, severidade, arquivo e localização, além de limites de entrada e AST;\n- árvore visual com layout determinístico e propriedades visuais;\n- Signals, dependências, eventos, handlers e atualização incremental;\n- rasterizador ARGB32 por software, texto bitmap, composição alfa e recursos de imagem;\n- hit testing e encaminhamento de eventos de ponteiro/teclado;\n- adaptador de frame GOP e contrato de apresentação do ZenithOS.

APIs principais: `nml_lexer_analisar`, `nml_parser_resultado`, `nml_analisar_sintaxe`, `nml_analisar`, `nml_analisar_arquivo`, registro de bibliotecas, funções e esquemas, `nml_ir_compilar_resultado`, `nml_ir_validar`, consultas da IR, `nml_runtime_criar`, `nml_runtime_preparar`, `nml_runtime_descartar`, `nml_reactive_contexto_criar`, `nml_reactive_sinal_criar`, `nml_reactive_sinal_ler`, `nml_reactive_sinal_definir`, `nml_reactive_dependencia_adicionar`, `nml_reactive_propriedade_registrar`, `nml_reactive_evento_emitir`, `nml_reactive_handler_registrar`, `nml_reactive_eventos_processar`, `nml_reactive_atualizar`, `nml_reactive_descartar`, `nml_graphics_superficie_criar`, `nml_graphics_renderizar`, `nml_graphics_renderizar_reativo`, `nml_graphics_hit_test`, `nml_graphics_entrada_processar`, `nml_graphics_backend_definir_zenithos` e `nml_graphics_backend_frame`.

A Fase 2 está concluída: a NML possui IR e runtime declarativo, árvore visual com layout determinístico, Signals, estados, dependências, eventos, handlers, rasterização nativa, recursos gráficos, hit testing, atualização incremental e integração de apresentação com o framebuffer do ZenithOS.

## CI

O workflow instala o compilador Nebula pelo instalador oficial, sem fazer checkout do repositório Nebula. O backend C11 é usado somente para compilar e executar o programa de testes da implementação NML; não é backend de produto da NML.

**Fase 1 concluída (100%). Fase 2 concluída (100%).** A suíte automatizada valida a linguagem, IR, layout, reatividade, rasterização e integração ABI do framebuffer. A Fase 3 permanece pendente.
