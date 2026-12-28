# Especificação Técnica da Nebula Markup Language (NML)

## 1. Objetivo

NML descreve interfaces declarativas. Seu núcleo prioriza interface nativa, layout determinístico e reatividade por Signals. HTML não é dependência do núcleo; conversão web exige biblioteca separada, importada e chamada explicitamente.

NML e Nebula são linguagens diferentes. A implementação do compilador, parser, runtime e bibliotecas NML será escrita em Nebula. A gramática e a semântica deste documento pertencem à NML.

## 2. Pipeline de processamento

1. Leitura UTF-8 e localização da fonte.
2. Análise léxica.
3. Análise sintática.
4. Construção da AST.
5. Validação estrutural.
6. Construção de escopos e tabela de símbolos.
7. Resolução de referências e importações.
8. Verificação de tipos e propriedades.
9. Construção da IR.
10. Preparação de recursos e componentes.
11. Execução pelo backend escolhido.

Erro léxico ou sintático fatal impede a geração de IR executável.

## 3. Documento e escopos

Um arquivo contém exatamente uma raiz cardinal. Só espaços e comentários podem precedê-la. A raiz possui identificador, metadados opcionais e declarações de primeiro nível.

Escopos são criados para raiz, janela, componente, bloco de controle e iteração. Declarações locais são visíveis no próprio escopo e em descendentes. Declarações filhas não são visíveis em escopos ancestrais. Variáveis de iteração e parâmetros existem somente no escopo correspondente.

## 4. Identificadores e referências

Identificadores começam por letra ASCII ou sublinhado; continuam com letras ASCII, dígitos, sublinhado ou hífen. Diferenciam maiúsculas e minúsculas. São únicos entre irmãos no mesmo escopo e podem repetir-se em escopos diferentes.

Referências são resolvidas a partir do escopo atual e sobem pelos escopos pais. Caminhos com pontos percorrem membros e filhos registrados na tabela de símbolos. Referência inexistente, ambígua ou fora do escopo é erro.

## 5. Tipos declarados opcionais

A forma elemento(id, tipo): conteúdo declara a categoria sintática esperada. O tipo é opcional e não é o nome do elemento.

| Tipo | Conteúdo válido |
|---|---|
| texto | literal textual |
| inteiro | literal inteiro |
| decimal | literal decimal |
| booleano | verdadeiro ou falso |
| nulo | nulo |
| cor | literal textual em formato de cor aceito |
| dimensao | literal com px, dp ou % |
| duracao | literal com ms ou s |
| lista | lista |
| objeto | objeto |
| expressao | expressão entre chaves, não classificada como objeto |
| referencia | referência iniciada por @ |

Sem tipo declarado, a categoria é inferida pela forma sintática. O parser preserva a distinção entre tipo declarado e inferido. Tipo incompatível é erro semântico. Não há conversão implícita.

## 6. Propriedades e valores

Propriedades usam nome, dois-pontos e valor, terminando em ponto e vírgula. Propriedades duplicadas no mesmo bloco são erro. A ordem é preservada na AST, mas não altera semântica, salvo contrato que diga o contrário.

Propriedades desconhecidas são erro em esquema fechado e aviso em esquema extensível. Nunca são descartadas silenciosamente. O hospedeiro registra os esquemas dos elementos, as propriedades permitidas e, opcionalmente, o tipo esperado de cada propriedade antes da validação. Em modo fechado, elemento não registrado é erro; em modo extensível, elementos customizados são aceitos. Identificadores nus em posição de valor são símbolos literais (por exemplo, aliases); referências a elementos e membros usam obrigatoriamente `@caminho`.

Valores numéricos são finitos. Inteiro não possui parte fracionária. Decimal usa ponto. Notação exponencial não é aceita nesta versão. Lista é ordenada e pode conter valores heterogêneos. Objeto possui nomes de propriedade únicos.

## 7. Expressões

Precedência da menor para maior: atribuição; ou; e; igualdade; comparação; soma/subtração; multiplicação/divisão/resto; unários; acesso e chamada; primários.

Atribuição é associativa à direita. Operadores binários são associativos à esquerda. Operadores:
- +: soma numérica ou concatenação de dois textos;
- -, *, / e %: operandos numéricos;
- comparações: números compatíveis ou dimensões da mesma unidade;
- == e !=: valores comparáveis do mesmo tipo;
- e, ou, ! e nao: booleanos;
- atribuição: destino mutável e valor compatível.

Chamadas devem resolver para função registrada no ambiente NML. Chamada arbitrária de símbolo não é permitida. A avaliação tem orçamento configurável de operações e profundidade.

## 8. Estado e Signals

Estado é armazenamento mutável local ao ciclo de vida do escopo. Signal é valor observável com dependências reativas. Leitura de Signal registra dependência; escrita incrementa sua versão e invalida os dependentes.

Atualização:
1. registrar leituras durante avaliação;
2. invalidar dependências após escrita;
3. agrupar atualizações no ciclo atual;
4. recalcular expressões dependentes;
5. atualizar somente os nós visuais afetados.

Escrita durante avaliação de expressão derivada é proibida. Escrita em handler de evento é permitida. Dependência circular produz erro de runtime.

## 9. Controles e repetição

Se avalia expressão booleana. Senao associa-se ao se anterior no mesmo bloco. Condição é reavaliada quando dependências reativas mudam.

Para avalia coleção ordenada. Cada item cria escopo local. Índice opcional começa em zero. Coleção vazia produz zero instâncias. Quando houver chave estável fornecida pelo modelo, a reconciliação preserva identidade; sem chave, a posição é usada como fallback.

## 10. Eventos

Handlers executam no ciclo de eventos do runtime. Argumentos são definidos pelo contrato do evento. Falha no handler gera diagnóstico e não encerra o processo hospedeiro. Evento não suportado pelo esquema do elemento é erro semântico.

## 11. Layout determinístico

Para a mesma árvore, propriedades, viewport, escala e métricas de fonte, o layout deve produzir a mesma geometria. Não pode depender de ordem de hash, relógio ou estado global não declarado.

Etapas: coletar restrições; resolver dimensões absolutas; resolver percentuais; distribuir espaço restante; alinhar e posicionar; calcular overflow e rolagem.

dp é unidade lógica; px é pixel do destino; % é relativo ao contêiner de referência. automatico depende do conteúdo e das restrições do pai. minimo e maximo são limites calculados, não números literais. Uso incompatível é erro.

## 12. Estilos

Precedência: propriedade explícita do elemento; estilo referenciado; padrão do esquema do elemento; padrão da plataforma. Não existe herança geral implícita. Somente propriedades declaradas herdáveis propagam-se a descendentes.

## 13. Componentes

Cada componente possui parâmetros tipados e escopo isolado por instância. Parâmetros obrigatórios devem existir; parâmetros extras são erro. Identificadores internos são locais à instância. Ciclos diretos ou indiretos são rejeitados. A origem dos nós é preservada para diagnósticos.

## 14. Importações e segurança

Arquivos são resolvidos relativamente ao documento declarante; bibliotecas, pelo catálogo do ambiente. Caminhos são normalizados e confinados às raízes permitidas. Ciclos de importação são erro. Unidade já carregada é reutilizada no mesmo grafo. Alias declarado com `como` cria um namespace qualificado para acessar os membros do módulo importado, por exemplo `@alias.membro`.

Texto não é executado como código. Integrações externas exigem declaração e autorização do hospedeiro. Segredos não devem ser incluídos em documentos ou diagnósticos.

## 15. Recursos e acessibilidade

Recursos são relativos ao documento declarante. O carregador valida formato, tamanho, acesso e disponibilidade. Recurso ausente é erro; recurso incompatível com backend gera diagnóstico de capacidade.

Acessibilidade mapeia rótulo, descrição, papel, foco e ordem de navegação para APIs nativas. Controles interativos sem nome acessível geram aviso; modo estrito pode elevá-lo a erro.

## 16. Responsividade, navegação e animação

Adaptações são avaliadas em ordem de declaração. Quando várias condições são verdadeiras, todas se aplicam nessa ordem; a última prevalece para a mesma propriedade.

Rotas devem referenciar telas declaradas. Parâmetros devem corresponder ao contrato do destino. Duração de animação é não negativa. Preferência de movimento reduzido deve ser respeitada.

## 17. Integração nativa e web

Backend nativo transforma IR em controles da plataforma. NML não depende de HTML. ZenithOS é o primeiro alvo prioritário.

Biblioteca nml.web é opcional e separada. Importar a biblioteca não converte automaticamente; uma operação explícita é necessária. A biblioteca gera HTML5/CSS estáticos a partir da IR. Recursos sem equivalência geram aviso ou erro conforme configuração.

## 18. Compatibilidade

Versão do documento é texto. O carregador compara com versões suportadas. Versão ausente usa padrão configurado pelo ambiente. Versão incompatível gera diagnóstico de compatibilidade próprio.

## 19. Conformidade por fase

**Fase 1:** aceita documentos da gramática, rejeita estruturas inválidas com diagnósticos localizados, preserva ordem e origem, valida tipos declarados, escopos, referências, importações e contratos estáticos de componentes. O parser é fail-fast nesta versão.

**Fase 2:** produz layout determinístico, executa o runtime declarativo, atualiza Signals e integra o backend nativo sem depender de HTML.

**Fase 3:** fornece biblioteca padrão e conversão web explícita, mantendo o núcleo independente de HTML.


## 20. IR e contexto de execução

A IR é uma árvore recursiva independente da plataforma. Cada nó contém identidade numérica determinística, identidade do pai, categoria sintática, nome, tipo declarado, tipo inferido, valor, arquivo de origem, linha, coluna e intervalos em bytes. A conversão percorre a AST em pré-ordem e atribui IDs sequenciais a partir de 1. A ordem e a hierarquia são preservadas. Cada categoria sintática é baixada para um opcode próprio da IR, como create_element, set_property, constant, resolve_reference, binary_operation e registered_call. A categoria original permanece registrada em kind, e o validador verifica a consistência entre kind e opcode.

A validação da IR verifica tipos de nó conhecidos, forma estrutural, identidade não nula e única, relação pai-filho, origem e limites de profundidade e quantidade. A API de alto nível recebe um resultado semântico válido; resultados inválidos não geram IR executável.

O runtime cria instâncias com identificador de contexto próprio. Cada instância mantém sua raiz, contagem, geração e ciclo de vida. Mantém também um registro de elementos com identidade, relação pai-filho, tag e ciclo de vida individual. As transições suportadas nesta etapa são created → prepared → disposed, tanto para a instância quanto para cada elemento registrado. Consultas de árvore e propriedades só ficam disponíveis após prepared; após disposed, a raiz é liberada e as consultas deixam de retornar nós. Descartar uma instância não altera outra.

Esta etapa apenas materializa e prepara a árvore declarativa. Não executa Signals, handlers, eventos, layout, recursos gráficos ou renderização; essas responsabilidades pertencem às etapas posteriores da Fase 2.
