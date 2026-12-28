# Gramática Formal da Nebula Markup Language (NML)

**Notação:** EBNF. Terminais entre aspas. Produções em maiúsculas. Esta gramática pertence à NML e não à linguagem de programação Nebula.

## 1. Convenções lexicais

~~~ebnf
LETRA              = "a"…"z" | "A"…"Z" ;
DIGITO             = "0"…"9" ;
IDENT_INICIO       = LETRA | "_" ;
IDENT_CONT         = LETRA | DIGITO | "_" | "-" ;
IDENTIFICADOR      = IDENT_INICIO, { IDENT_CONT } ;

INTEIRO            = DIGITO, { DIGITO } ;
DECIMAL            = DIGITOS, ".", DIGITOS ;
DIGITOS            = DIGITO, { DIGITO } ;
NUMERO             = DECIMAL | INTEIRO ;
DIMENSAO           = NUMERO, ("px" | "dp" | "%") ;
DURACAO            = NUMERO, ("ms" | "s") ;
BOOLEANO           = "verdadeiro" | "falso" ;
NULO               = "nulo" ;
TEXTO              = '"', { CARACTERE_TEXTO | ESCAPE }, '"' ;
ESCAPE             = "\\", ("n" | "t" | "r" | '"' | "\\") ;
REFERENCIA         = "@", CAMINHO ;
CAMINHO            = IDENTIFICADOR, { ".", IDENTIFICADOR } ;
PALAVRA_RESERVADA_EXCETO_SENAO = PALAVRA_RESERVADA ; (* permitida como propriedade somente antes de ":" *)
~~~

Comentários de linha começam por duas barras e terminam na quebra de linha. Comentários de bloco começam por barra e asterisco e terminam por asterisco e barra; não são aninháveis. Espaços e comentários são ignorados entre tokens, nunca dentro de strings.

## 2. Documento e elementos

~~~ebnf
DOCUMENTO              = ESPACOS, DECLARACAO_CARDINAL, ESPACOS, FIM_ARQUIVO ;
DECLARACAO_CARDINAL    = "nml", ESPACOS, "raiz", ARGUMENTO_RAIZ, ":", BLOCO_RAIZ ;
ARGUMENTO_RAIZ         = "(", IDENTIFICADOR, ")" ;
BLOCO_RAIZ             = "{", ESPACOS, { ITEM_RAIZ }, ESPACOS, "}", ";" ;
ITEM_RAIZ              = METADADO_RAIZ | ITEM_BLOCO ;
BLOCO                  = "{", ESPACOS, { ITEM_BLOCO }, ESPACOS, "}", ";" ;
ITEM_BLOCO             = DECLARACAO_ELEMENTO | DECLARACAO_CONTROLE | PROPRIEDADE ;
DECLARACAO_ELEMENTO    = IDENTIFICADOR, ARGUMENTOS, ":", CONTEUDO, ";" ;
ARGUMENTOS             = "(", IDENTIFICADOR, [ ESPACOS, ",", ESPACOS, TIPO_CONTEUDO ], ")" ;
CONTEUDO               = BLOCO_INTERNO | VALOR ;
BLOCO_INTERNO          = "{", ESPACOS, { ITEM_BLOCO }, ESPACOS, "}" ;
PROPRIEDADE            = NOME_PROPRIEDADE, ":", VALOR, ";" ;
NOME_PROPRIEDADE       = IDENTIFICADOR | PALAVRA_RESERVADA_EXCETO_SENAO ;
~~~

O terminador ponto e vírgula pertence à declaração externa e aparece depois do bloco ou do valor. A declaração cardinal é única e somente pode aparecer no início do documento.

## 3. Tipos declarados

~~~ebnf
TIPO_CONTEUDO          = "texto" | "inteiro" | "decimal" | "booleano"
                       | "nulo" | "cor" | "dimensao" | "duracao"
                       | "lista" | "objeto" | "expressao" | "referencia" ;
~~~

O segundo argumento é opcional e representa a categoria esperada do conteúdo.

## 4. Valores

~~~ebnf
VALOR                  = TEXTO | NUMERO | BOOLEANO | NULO | DIMENSAO
                       | DURACAO | LISTA | OBJETO | EXPRESSAO
                       | REFERENCIA | PALAVRA_DIMENSAO | IDENTIFICADOR
                       | BLOCO_EXECUCAO ;
PALAVRA_DIMENSAO       = "automatico" | "minimo" | "maximo" ;
LISTA                  = "[", ESPACOS, [ VALOR, { ESPACOS, ",", ESPACOS, VALOR } ],
                         ESPACOS, "]" ;
OBJETO                 = "{", ESPACOS, { PROPRIEDADE }, ESPACOS, "}" ;
EXPRESSAO              = "{", EXPRESSAO_INTERNA, "}" ;
BLOCO_EXECUCAO         = "{", EXPRESSAO_INTERNA, ";",
                         { EXPRESSAO_INTERNA, ";" }, "}" ;
~~~

Identificador nu em posição de valor é um símbolo literal, usado por exemplo em aliases como `como: botao;`; não é uma referência resolvida. Para acessar um símbolo do documento, use `@caminho`. Chaves vazias em contexto de valor representam objeto vazio. Expressão vazia é inválida. A distinção objeto/expressão usa a sequência inicial: identificador seguido de dois-pontos inicia objeto; outra expressão válida inicia expressão.

## 5. Declarações de controle

~~~ebnf
DECLARACAO_CONTROLE    = DECLARACAO_SE | DECLARACAO_SENAO | DECLARACAO_PARA ;
DECLARACAO_SE          = "se", "(", EXPRESSAO_INTERNA, ")", ":", BLOCO_INTERNO, ";" ;
DECLARACAO_SENAO       = "senao", ":", BLOCO_INTERNO, ";" ;
DECLARACAO_PARA        = "para", "(", VARIAVEL_ITERACAO, "em",
                         EXPRESSAO_INTERNA, ")", ":", BLOCO_INTERNO, ";" ;
VARIAVEL_ITERACAO      = IDENTIFICADOR
                       | "(", IDENTIFICADOR, ",", IDENTIFICADOR, ")" ;
~~~

Senao associa-se ao se imediatamente anterior, sem alternativa e no mesmo bloco. Senao sem associação é erro estrutural.

## 6. Expressões e precedência

~~~ebnf
EXPRESSAO_INTERNA      = ATRIBUICAO ;
ATRIBUICAO             = LOGICA_OU, [ "=", ATRIBUICAO ] ;
LOGICA_OU              = LOGICA_E, { "ou", LOGICA_E } ;
LOGICA_E               = IGUALDADE, { "e", IGUALDADE } ;
IGUALDADE              = COMPARACAO, [ ("==" | "!="), COMPARACAO ] ;
COMPARACAO             = SOMA, [ ("<" | "<=" | ">" | ">="), SOMA ] ;
SOMA                   = PRODUTO, { ("+" | "-"), PRODUTO } ;
PRODUTO                = UNARIO, { ("*" | "/" | "%"), UNARIO } ;
UNARIO                 = [ "!" | "nao" | "-" | "+" ], POSFIXO ;
POSFIXO                = PRIMARIO, { ACESSO | CHAMADA } ;
ACESSO                 = ".", IDENTIFICADOR ;
CHAMADA                = "(", [ EXPRESSAO_INTERNA, { ",", EXPRESSAO_INTERNA } ], ")" ;
PRIMARIO               = NUMERO | TEXTO | BOOLEANO | NULO | REFERENCIA
                       | IDENTIFICADOR | LISTA | OBJETO
                       | "(", EXPRESSAO_INTERNA, ")" ;
~~~

Precedência cresce de cima para baixo. Atribuição é associativa à direita; operadores binários restantes são associativos à esquerda. Comparações encadeadas não são permitidas sem agrupamento explícito.

## 7. Metadados

~~~ebnf
METADADO_RAIZ          = ("arquivo" | "arq" | "versao" | "vers"),
                         "(", QUALIFICADOR, ")", ":", VALOR, ";" ;
QUALIFICADOR           = "unico" | "multiplo" | "todas" ;
~~~

Metadados só são reconhecidos no nível raiz. A produção ITEM_RAIZ os permite nesse nível e os exclui de BLOCO/ITEM_BLOCO, portanto não podem aparecer dentro de janela, componente ou outro elemento.

## 8. Regras lexicais adicionais

- Correspondência mais longa para operadores e unidades.
- Palavras reservadas são reconhecidas quando o token completo coincide.
- Identificadores diferenciam maiúsculas e minúsculas.
- Strings usam aspas duplas, não podem conter quebra de linha literal.
- Números usam ponto decimal, sem separador de milhar e sem notação exponencial nesta versão.
- Indentação não é significativa.
- O lexer mantém arquivo, linha, coluna e intervalo de bytes para cada token.

## 9. Desambiguação e parser

1. No bloco de elemento, identificador seguido de parênteses inicia declaração de elemento.
2. No bloco, identificador seguido de dois-pontos inicia propriedade.
3. Em contexto de valor, chaves com identificador seguido de dois-pontos iniciam objeto; demais chaves iniciam expressão.
4. O bloco de elemento é reconhecido pelo contexto após dois-pontos de uma declaração.
5. O terminador ponto e vírgula fecha a declaração externa.
6. Metadados não podem aparecer em blocos internos.
7. O parser constrói a associação de senao; runtime não tenta inferi-la.
8. A gramática das expressões é NML e não deve ser substituída pela gramática Nebula.

## 10. Limites

A gramática não decide se um elemento está disponível em determinada plataforma, se uma referência externa está autorizada ou se um recurso pode ser carregado. Essas regras pertencem à validação semântica e ao ambiente de execução.
