# Análise arquitetural e plano estratégico da NML

**Projeto:** Nebula Markup Language (NML)  
**Organização:** Korczak Technologies  
**Data da análise:** 28/12/2026  
**Base analisada:** branch `main`, documentação normativa e implementação em `source/main.nbx`.  
**Status:** análise e planejamento; nenhuma implementação do motor foi alterada nesta entrega.

## Objetivo

Definir a evolução da NML para uma linguagem de interface gráfica de primeira linha: nativa, multiplataforma, acessível, eficiente, extensível e simples de utilizar. O objetivo competitivo é alcançar e superar, em áreas claramente definidas, a experiência de desenvolvimento de tecnologias como Flutter, Qt Quick, SwiftUI, Jetpack Compose e interfaces web modernas.

“Melhor do mundo” é uma meta estratégica, não uma propriedade que possa ser declarada antecipadamente. Ela precisa ser demonstrada por conformidade, desempenho reproduzível, qualidade visual, acessibilidade, portabilidade, documentação e adoção.

## Conclusão executiva

A NML já possui uma fundação real: lexer, parser, AST, validação, resolução de módulos, IR, runtime declarativo, layout determinístico, Signals, eventos, rasterizador de software, recursos gráficos, hit testing, ABI de apresentação para ZenithOS e conversão web estática opcional.

Entretanto, a conclusão das Fases 1–3 significa que os critérios atuais do roadmap foram atendidos; não significa que a NML já tenha a abrangência ou maturidade de um toolkit gráfico moderno. A implementação atual é um primeiro motor nativo funcional e um bom ponto de partida.

Os principais bloqueios para uma linguagem gráfica de classe mundial são:

1. Estado global no lexer, parser, validador e resolvedor, impedindo uma arquitetura naturalmente reentrante e concorrente.
2. Implementação concentrada em um único arquivo de aproximadamente 8.978 linhas e 252 declarações de funções.
3. Renderer exclusivamente por software, com buffer de pixels armazenado como lista de `u64`, apesar de o formato visual ser ARGB32.
4. Texto limitado a uma fonte bitmap 5×7, sem shaping Unicode, fontes vetoriais, métricas tipográficas reais ou bidi completo.
5. Layout próprio ainda limitado a fluxos horizontal, vertical e sobreposição; rolagem efetiva, Grid e breakpoints responsivos não estão implementados.
6. Reatividade baseada em valores textuais e handlers com ações predefinidas; o caminho reativo atual aplica propriedades a caixas já calculadas, sem executar novamente o algoritmo de layout.
7. Acessibilidade nativa ainda não aparece como subsistema implementado no código analisado.
8. Falta um host de aplicação completo e multiplataforma com janela, event loop, input moderno e apresentação contínua. O preview Linux atual é estático.
9. A conversão web é estática e não preserva o comportamento dinâmico da aplicação nativa.

## Princípios que não devem ser quebrados

- A implementação própria da NML permanece em Nebula.
- NML e Nebula continuam sendo linguagens diferentes.
- O núcleo NML não depende de HTML, CSS, DOM ou navegador.
- NML continua sendo a autoridade sobre estrutura, identidade, árvore visual, layout, ciclo de vida e eventos.
- NSL continua sendo a autoridade sobre estilos, temas, animações e estados visuais.
- Nebula continua responsável pela lógica de aplicação, dados e orquestração.
- ZenithOS continua sendo um alvo prioritário, sem impedir outros sistemas.
- Bibliotecas externas podem ser usadas como motores internos por adaptadores bem definidos; elas não devem substituir a linguagem nem criar APIs públicas concorrentes.
- Deve existir um backend de software funcional, inclusive para hardware sem GPU.

## Relatórios

| Documento | Conteúdo |
|---|---|
| [01 — Diagnóstico atual](01-DIAGNOSTICO-ATUAL.md) | Evidências, pontos fortes, limitações e riscos do código atual |
| [02 — Arquitetura-alvo](02-ARQUITETURA-ALVO.md) | Organização técnica recomendada para a NML madura |
| [03 — Tecnologias e stack](03-TECNOLOGIAS-E-STACK.md) | Tecnologias de referência e critérios de adoção |
| [04 — Roadmap mestre](04-ROADMAP-MESTRE.md) | Sequência de evolução após as Fases 1–3 |
| [05 — Requisitos e benchmarks](05-REQUISITOS-E-BENCHMARKS.md) | Como medir qualidade, desempenho e maturidade |
| [06 — Riscos e decisões](06-RISCOS-E-DECISOES.md) | Decisões arquiteturais que precisam ser preservadas |

## Recomendação prioritária

Não reescrever a NML do zero. Preservar o que já funciona, congelar contratos públicos da versão 1.0, estabelecer testes de referência e evoluir a implementação em camadas. A próxima etapa deve ser uma estabilização arquitetural, não a adição indiscriminada de dezenas de elementos e palavras-chave.

A NML deve ganhar capacidade por meio de um pequeno conjunto de abstrações poderosas: componentes tipados, layout expressivo, texto correto para todos os idiomas, renderização acelerada, acessibilidade nativa, reatividade transacional e integração multiplataforma.

## Limites desta análise

A análise foi baseada nos documentos e no código-fonte consultados na branch `main`. Os achados de código são inspeções estáticas; não foi executada uma nova bateria de benchmarks ou testes de runtime nesta tarefa. Os estados de conclusão das fases e execuções de CI foram lidos nos documentos do repositório, não reexecutados independentemente. Antes de transformar cada recomendação em tarefa de implementação, devem ser produzidos testes de reprodução e medições.
