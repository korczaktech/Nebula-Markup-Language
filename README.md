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

A documentação define o contrato técnico. Ela não significa que lexer, parser, runtime ou backends já estejam implementados.
