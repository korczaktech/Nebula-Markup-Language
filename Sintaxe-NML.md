# Sintaxe da Nebula Markup Language (NML)

> **Documento de definição da linguagem**
>
> Este documento registra a sintaxe proposta para a NML. As construções preenchidas nesta revisão são propostas sintáticas para formar uma linguagem coerente com as decisões já registradas. Os campos de regras semânticas e decisões de comportamento permanecem em aberto para definição do autor.
>
> **Convenções:** todo elemento exige identificador entre parênteses; blocos começam com `: {` e terminam com `};`; declarações simples terminam com `;`. A palavra `nml` inicia uma declaração cardinal.

---

## 1. Identidade e extensão dos arquivos

Defina a extensão dos arquivos, o nome oficial da linguagem, a versão da sintaxe e se haverá uma declaração de versão obrigatória no início do documento.

**Sintaxe Definitiva**
```nml
nml programa-base(base): {
    arquivo(unico): janela.nml;
    versao(unico): 1.0;
};
```

Quando houver mais de um valor, utiliza-se um bloco:

```nml
nml programa-base(base): {
    arquivo(multiplo): {
        janela.nml;
        interface.nml;
    };
    versao(multiplo): {
        1.0;
        1.1;
    };
};
```

- `arquivo` pode ser abreviado como `arq`.
- `versao` pode ser abreviado como `vers`.
- Os qualificadores `unico`, `multiplo` e `todas` fazem parte da declaração.

**Regras ainda a definir**
- [Definir a política completa de acesso entre arquivos.]
- [Definir a política completa de compatibilidade de versões.]

## 2. Elemento raiz do documento

**Sintaxe Definitiva**
```nml
nml raiz(aplicacao): {
    // declarações principais do documento
};
```

O elemento `raiz` identifica a raiz estrutural do documento. Seu identificador é obrigatório.

**Regras ainda a definir**
- [Definir se um arquivo pode declarar mais de uma raiz.]
- [Definir quais declarações podem ser filhas diretas da raiz.]

## 3. Declaração de uma interface ou janela

**Sintaxe Definitiva**
```nml
nml raiz(aplicacao): {
    janela(principal): {
        titulo: "Minha aplicação";
        largura: 800;
        altura: 600;
    };
};
```

A declaração `janela` recebe um identificador obrigatório. Suas configurações são declaradas no interior do bloco.

**Regras ainda a definir**
- [Definir propriedades obrigatórias e valores padrão da janela.]
- [Definir limites de quantidade e ciclo de vida das janelas.]

## 4. Elementos e componentes

**Sintaxe Definitiva**
```nml
nml raiz(exemplo): {
    coluna(conteudo): {
        texto(titulo): "Olá, mundo!";
        botao(confirmar): {
            texto(rotulo): "Continuar";
        };
    };
};
```

Um elemento é declarado pelo nome do tipo, seguido de um identificador obrigatório e, opcionalmente, de uma declaração de tipo após uma vírgula.

A forma geral é:

```nml
elemento(identificador): {};
elemento(identificador, declaracao): {};
```

O segundo argumento informa explicitamente a categoria sintática do conteúdo ou da estrutura declarada. Ele é opcional: quando omitido, o parser deverá inferir a categoria a partir da forma do conteúdo, conforme as regras que ainda serão definidas.

Exemplos:

```nml
painel(principal, objeto): {
    titulo: "Painel";
    visivel: verdadeiro;
};

texto(mensagem, texto): "Olá, mundo!";

texto(resultado, expressao): { usuario.nome + " - " + usuario.id };

lista(produtos, lista): ["teclado", "mouse"];

configuracao(aplicacao, referencia): @configuracoes.principal;
```

A declaração de tipo não substitui o identificador. O primeiro argumento continua identificando o elemento; o segundo, quando presente, declara o tipo.

## 5. Abertura, fechamento e elementos vazios

**Sintaxe Definitiva**
```nml
texto(titulo): "Bem-vindo";

imagem(logo): {
    origem: "recursos/logo.png";
};

botao(sem-conteudo): {};
```

- Bloco sem declaração explícita: `nome(identificador): {` ... `};`.
- Bloco com declaração explícita: `nome(identificador, declaracao): {` ... `};`.
- Declaração simples: `nome(identificador): valor;`.
- Declaração simples tipada: `nome(identificador, declaracao): valor;`.
- Elemento vazio: `nome(identificador): {};` ou `nome(identificador, declaracao): {};`.
- O identificador entre parênteses é obrigatório em todos os elementos.
- A declaração de tipo, após a vírgula, é opcional.
- O fechamento de blocos com `};` é obrigatório.

Um elemento vazio não apresenta conteúdo visual por si só. A declaração explícita não altera o formato de abertura ou fechamento do elemento.

## 6. Hierarquia e aninhamento

**Sintaxe Definitiva**
```nml
nml raiz(aplicacao): {
    janela(principal): {
        coluna(conteudo): {
            cabecalho(superior): {
                texto(titulo): "Página inicial";
            };
            conteudo(principal): {
                botao(acao): {
                    texto(rotulo): "Salvar";
                };
            };
        };
    };
};
```

A hierarquia é representada pelo aninhamento dos blocos. Cada bloco filho é declarado integralmente dentro do bloco pai.

**Regras ainda a definir**
- [Definir quais tipos de elemento podem conter quais outros tipos.]
- [Definir limites de profundidade e restrições de hierarquia.]

## 7. Atributos e propriedades

**Sintaxe Definitiva**
As propriedades são declaradas dentro do bloco do elemento, usando `nome: valor;`. Elas não são elementos e, portanto, não recebem identificador próprio.

```nml
botao(confirmar): {
    largura: 160;
    altura: 44;
    habilitado: verdadeiro;
    texto: "Confirmar";
};
```

Uma propriedade pode receber um valor literal, uma lista, um objeto ou uma expressão:

```nml
caixa(painel): {
    margem: 12;
    dimensao: [320, 180];
    configuracao: {
        alinhamento: "centro";
        visivel: verdadeiro;
    };
    largura: { janela.largura - 32 };
};
```

**Regras ainda a definir**
- [Definir propriedades obrigatórias e opcionais por elemento.]
- [Definir valores padrão, propriedades desconhecidas e duplicidade.]
- [Definir se propriedades podem ser alteradas em tempo de execução.]

## 8. Tipos de valores

**Sintaxe Definitiva**
```nml
exemplo(valores): {
    texto: "Olá";
    inteiro: 42;
    decimal: 3.14;
    booleano_verdadeiro: verdadeiro;
    booleano_falso: falso;
    nulo: nulo;
    cor: "#202020";
    dimensao: 320px;
    duracao: 200ms;
    lista: ["um", "dois", "tres"];
    objeto: {
        nome: "Painel";
        visivel: verdadeiro;
    };
    referencia: @janela.principal;
};
```

Formas sintáticas propostas:
- Texto: entre aspas duplas.
- Inteiro e decimal: números sem aspas.
- Booleanos: `verdadeiro` e `falso`.
- Nulo: `nulo`.
- Cor, dimensão e duração: literal com formato ou unidade.
- Lista: valores separados por vírgula entre colchetes.
- Objeto: propriedades dentro de chaves.
- Referência: iniciada por `@`.

Essas categorias também podem ser informadas opcionalmente como segundo argumento do elemento, por exemplo `painel(principal, objeto)` ou `texto(saida, expressao)`. A declaração indica a categoria esperada para o conteúdo; ela não muda a representação do valor.

**Regras ainda a definir**
- [Definir os tipos efetivamente suportados pelo núcleo.]
- [Definir conversões, intervalos válidos e validação de tipos.]
- [Definir formatos oficiais de cor, dimensão e duração.]

## 9. Texto e conteúdo textual

**Sintaxe Definitiva**
O conteúdo textual direto é declarado como valor de um elemento:

```nml
texto(mensagem): "Este é um texto.";
```

Para texto com partes dinâmicas, utiliza-se uma expressão:

```nml
texto(saudaçao): { "Olá, " + usuario.nome };
```

Para conteúdo textual com elementos filhos, utiliza-se um bloco:

```nml
texto(mensagem): {
    conteudo: "Este é um ";
    destaque(palavra): "texto importante";
};
```

**Regras ainda a definir**
- [Definir se texto puro pode aparecer diretamente entre declarações filhas.]
- [Definir concatenação, normalização de espaços e conteúdo misto.]
- [Definir como quebras de linha são exibidas.]

## 10. Identificadores e referências entre elementos

**Sintaxe Definitiva**
Todo elemento recebe seu identificador obrigatório entre parênteses. Para referenciar um elemento, utiliza-se `@` seguido do caminho de identificação:

```nml
nml raiz(aplicacao): {
    janela(principal): {
        campo(nome): {
            texto: "Nome";
        };
        botao(salvar): {
            alvo: @campo.nome;
        };
    };
};
```

Uma referência também pode ser atribuída a uma propriedade:

```nml
rotulo(nome-usuario): {
    referencia: @campo.nome;
};
```

**Regras ainda a definir**
- [Definir escopo e unicidade dos identificadores.]
- [Definir resolução de referências, referências externas e referências inexistentes.]
- [Definir se identificadores podem conter hífen e quais caracteres são permitidos.]

## 11. Comentários

**Sintaxe Definitiva**
Comentário de uma linha:

```nml
// Este é um comentário.
```

Comentário de múltiplas linhas:

```nml
/*
Este é um comentário
com várias linhas.
*/
```

Comentários não são declarações e não recebem identificador.

**Regras ainda a definir**
- [Definir se comentários podem aparecer em qualquer posição.]
- [Definir se comentários podem ser aninhados.]

## 12. Espaços, tabulações e formatação

**Sintaxe Definitiva**
A estrutura visual do código utiliza indentação convencional:

```nml
coluna(conteudo): {
    texto(primeiro): "Primeiro";
    texto(segundo): "Segundo";
};
```

Espaços e quebras de linha podem separar tokens e organizar declarações. A separação entre declarações é indicada pelos delimitadores próprios, não pela indentação.

**Regras ainda a definir**
- [Definir se a indentação é apenas visual ou também validada.]
- [Definir o tratamento de espaços dentro de strings.]
- [Definir se tabulações e espaços são equivalentes.]

## 13. Caracteres especiais e escapes

**Sintaxe Definitiva**
Strings utilizam aspas duplas. Os escapes propostos são:

```nml
texto(exemplo): "Ele disse: \"Olá!\"";
texto(linhas): "Linha 1\nLinha 2";
texto(barra): "C:\\arquivos\\imagem.png";
texto(tab): "Coluna 1\tColuna 2";
```

Sequências propostas:
- `\n`: quebra de linha.
- `\t`: tabulação.
- `\r`: retorno de carro.
- `\"`: aspas duplas.
- `\\`: barra invertida.

**Regras ainda a definir**
- [Definir a tabela normativa de escapes.]
- [Definir suporte e validação de Unicode.]
- [Definir comportamento para sequências de escape inválidas.]

## 14. Expressões e valores dinâmicos

**Sintaxe Definitiva**
Uma expressão é delimitada por chaves:

```nml
texto(total): { preco * quantidade };
texto(nome): { usuario.nome };
texto(saudaçao): { "Olá, " + usuario.nome };
caixa(largura-dinamica): {
    largura: { janela.largura - 32 };
};
```

Chamadas de função podem ser representadas dentro de expressões:

```nml
botao(salvar): {
    ao_clicar: { salvar_documento() };
};
```

**Regras ainda a definir**
- [Definir operadores, precedência e associatividade.]
- [Definir funções permitidas, chamadas e efeitos colaterais.]
- [Definir escopo e resolução de nomes.]
- [Definir limites de execução e tratamento de erros.]

## 15. Variáveis e estado da interface

**Sintaxe Definitiva**
Declarações de estado utilizam o elemento `estado`:

```nml
estado(contador): {
    inicial: 0;
};

estado(usuario): {
    inicial: "Visitante";
};
```

A leitura do valor ocorre pelo identificador:

```nml
texto(valor-contador): { contador };
```

A alteração é expressa por atribuição:

```nml
acao(incrementar): {
    executar: { contador = contador + 1 };
};
```

**Regras ainda a definir**
- [Definir escopo, mutabilidade e ciclo de vida dos estados.]
- [Definir diferença formal entre estado comum e Signal.]
- [Definir quando alterações provocam atualização visual.]

## 16. Signals e reatividade

**Sintaxe Definitiva**
Declaração:

```nml
signal(contador): {
    inicial: 0;
};
```

Leitura:

```nml
texto(valor): { contador.valor };
```

Escrita:

```nml
acao(incrementar): {
    executar: { contador.valor = contador.valor + 1 };
};
```

Uso em elemento visual:

```nml
texto(resultado): {
    conteudo: { contador.valor };
};
```

**Regras ainda a definir**
- [Definir assinatura, dependências e atualização dos Signals.]
- [Definir granularidade das atualizações.]
- [Definir ciclo de vida, descarte e comportamento em dependências circulares.]
- [Definir se Signal é uma palavra reservada ou uma declaração de componente do núcleo.]

## 17. Eventos e ações do usuário

**Sintaxe Definitiva**
Eventos são propriedades cujo valor é uma expressão:

```nml
botao(confirmar): {
    ao_clicar: { confirmar() };
    ao_pressionar: { pressionar_confirmar() };
};

campo(nome): {
    ao_alterar: { atualizar_nome(valor) };
    ao_receber_foco: { destacar_campo() };
    ao_perder_foco: { validar_nome() };
};
```

O nome do evento é escrito como propriedade e seu manipulador como expressão entre chaves.

**Regras ainda a definir**
- [Definir catálogo oficial de eventos por elemento.]
- [Definir argumentos, ordem de execução e propagação.]
- [Definir cancelamento, concorrência e tratamento de falhas.]

## 18. Condicionais

**Sintaxe Definitiva**
```nml
se(usuario.autenticado): {
    texto(boas-vindas): "Bem-vindo!";
};

senao: {
    texto(aviso): "Entre na sua conta.";
};
```

Condição com alternativa explícita:

```nml
se(contador > 0): {
    texto(positivo): "Há itens.";
};
senao: {
    texto(vazio): "Nenhum item.";
};
```

**Regras ainda a definir**
- [Definir associação entre `senao` e o `se` correspondente.]
- [Definir avaliação e atualização de condições dinâmicas.]
- [Definir se haverá alternativas múltiplas.]

## 19. Repetição e listas dinâmicas

**Sintaxe Definitiva**
```nml
para(produto em produtos): {
    texto(nome-produto): { produto.nome };
};
```

Com índice:

```nml
para((produto, indice) em produtos): {
    texto(item): { indice + " - " + produto.nome };
};
```

A coleção é indicada após `em`; o identificador do item é declarado entre parênteses.

**Regras ainda a definir**
- [Definir sintaxe definitiva para item e índice.]
- [Definir identidade, atualização e remoção de itens.]
- [Definir comportamento para coleção vazia e coleção alterada.]
- [Definir suporte a filtros e ordenação.]

## 20. Layout e posicionamento

**Sintaxe Definitiva**
As propriedades de layout são declaradas dentro dos elementos:

```nml
coluna(conteudo): {
    largura: 100%;
    altura: automatico;
    espacamento: 12dp;
    alinhamento: "centro";
    distribuicao: "inicio";

    texto(titulo): "Painel";
    linha(acoes): {
        espacamento: 8dp;
        botao(cancelar): {};
        botao(confirmar): {};
    };
};
```

Outras propriedades podem ser escritas da mesma forma:

```nml
caixa(painel): {
    margem: [8dp, 12dp, 8dp, 12dp];
    preenchimento: 16dp;
    posicao: "relativa";
    largura_minima: 120dp;
    largura_maxima: 640dp;
    rolagem: "vertical";
};
```

**Regras ainda a definir**
- [Definir modelos oficiais de layout e seus elementos.]
- [Definir significado, ordem e unidade das medidas.]
- [Definir comportamento de overflow, rolagem e redimensionamento.]
- [Definir regras de alinhamento e distribuição.]

## 21. Aparência e estilos

**Sintaxe Definitiva**
Estilos podem ser declarados como elementos identificados:

```nml
estilo(botao-principal): {
    fundo: "#3157D5";
    cor_texto: "#FFFFFF";
    raio: 8dp;
    fonte_tamanho: 16dp;
    opacidade: 1;
};
```

Aplicação de estilo:

```nml
botao(confirmar): {
    estilo: @estilo.botao-principal;
    texto: "Continuar";
};
```

Propriedades visuais também podem ser declaradas diretamente no elemento:

```nml
texto(titulo): {
    cor: "#202020";
    fonte_tamanho: 24dp;
    peso_fonte: "negrito";
};
```

**Regras ainda a definir**
- [Definir herança, escopo, precedência e composição de estilos.]
- [Definir temas e estados visuais padronizados.]
- [Definir catálogo de propriedades visuais suportadas.]

## 22. Dimensões, unidades e medidas

**Sintaxe Definitiva**
As unidades são anexadas ao número:

```nml
caixa(painel): {
    largura: 320dp;
    altura: 180dp;
    margem: 12dp;
    opacidade: 0.8;
};

caixa(fluida): {
    largura: 100%;
    altura: automatico;
};
```

Unidades propostas para a sintaxe:
- `px`
- `dp`
- `%`
- `ms`
- `s`

Palavras especiais propostas: `automatico`, `minimo`, `maximo`.

**Regras ainda a definir**
- [Definir unidades oficiais e conversões por plataforma.]
- [Definir interpretação de números sem unidade.]
- [Definir medidas relativas, limites e valores especiais.]

## 23. Recursos externos e arquivos

**Sintaxe Definitiva**
```nml
imagem(logo): {
    origem: "recursos/logo.png";
    descricao: "Logotipo";
};

fonte(principal): {
    origem: "recursos/fonte.ttf";
};

audio(notificacao): {
    origem: "recursos/notificacao.ogg";
};
```

O caminho do recurso é informado pela propriedade `origem`, com valor textual.

**Regras ainda a definir**
- [Definir resolução de caminhos relativos e diretórios permitidos.]
- [Definir formatos suportados e carregamento.]
- [Definir comportamento de recurso ausente e política de segurança.]

## 24. Componentes reutilizáveis e parâmetros

**Sintaxe Definitiva**
Declaração de componente:

```nml
componente(botao-acao): {
    parametro(rotulo): {
        tipo: texto;
    };

    botao(botao-interno): {
        texto(texto-interno): { rotulo };
    };
};
```

Utilização:

```nml
instancia(salvar): {
    componente: @componente.botao-acao;
    parametros: {
        rotulo: "Salvar";
    };
};
```

**Regras ainda a definir**
- [Definir escopo, visibilidade e resolução dos componentes.]
- [Definir parâmetros obrigatórios, opcionais e valores padrão.]
- [Definir slots, conteúdo fornecido pelo chamador e composição.]
- [Definir recursão e ciclo de vida de instâncias.]

## 25. Importações e módulos

**Sintaxe Definitiva**
Importação de arquivo:

```nml
importar(componentes): {
    arquivo: "componentes/botoes.nml";
};
```

Importação de biblioteca:

```nml
importar(controles): {
    biblioteca: "nml.controles";
};
```

Importação com nome local:

```nml
importar(botao-externo): {
    arquivo: "componentes/botao.nml";
    como: botao;
};
```

**Regras ainda a definir**
- [Definir resolução de módulos, caminhos e dependências.]
- [Definir visibilidade, conflitos de nomes e importações cíclicas.]
- [Definir permissões de acesso entre arquivos.]

## 26. Acessibilidade e semântica

**Sintaxe Definitiva**
```nml
botao(salvar): {
    acessibilidade: {
        rotulo: "Salvar documento";
        descricao: "Salva as alterações atuais";
        papel: "botao";
    };
};

imagem(grafico): {
    origem: "recursos/grafico.png";
    acessibilidade: {
        descricao: "Gráfico de desempenho mensal";
    };
};
```

**Regras ainda a definir**
- [Definir propriedades semânticas obrigatórias por tipo de elemento.]
- [Definir navegação por teclado, foco e ordem de leitura.]
- [Definir compatibilidade com tecnologias assistivas.]

## 27. Responsividade e adaptação de tela

**Sintaxe Definitiva**
```nml
adaptacao(telas): {
    condicao: { janela.largura < 600dp };
    aplicar: {
        coluna(conteudo): {
            espacamento: 8dp;
        };
    };
};
```

Uma alternativa de declaração por faixa:

```nml
responsividade(principal): {
    estreita: {
        coluna(layout): {};
    };
    larga: {
        linha(layout): {};
    };
};
```

**Regras ainda a definir**
- [Definir breakpoints e categorias de tela.]
- [Definir prioridade quando mais de uma condição for válida.]
- [Definir adaptação por orientação, densidade e capacidade do dispositivo.]

## 28. Navegação entre telas

**Sintaxe Definitiva**
Declaração de tela:

```nml
tela(inicio): {
    titulo: "Início";
};
```

Declaração de rota:

```nml
rota(perfil): {
    destino: @tela.perfil;
    parametro: usuario_id;
};
```

Ação de navegação:

```nml
botao(abrir-perfil): {
    ao_clicar: { navegar(@rota.perfil) };
};
```

**Regras ainda a definir**
- [Definir ciclo de navegação, histórico e retorno.]
- [Definir passagem, validação e persistência de parâmetros.]
- [Definir comportamento para rota inexistente.]

## 29. Animações e transições

**Sintaxe Definitiva**
```nml
animacao(entrada): {
    propriedade: "opacidade";
    de: 0;
    para: 1;
    duracao: 200ms;
    atraso: 0ms;
    curva: "suave";
};

transicao(painel): {
    animacao: @animacao.entrada;
};
```

**Regras ainda a definir**
- [Definir propriedades animáveis e curvas disponíveis.]
- [Definir interrupção, concorrência e redução de movimento.]
- [Definir eventos de início, término e cancelamento.]

## 30. Formulários e validação de entrada

**Sintaxe Definitiva**
```nml
formulario(cadastro): {
    campo(email): {
        tipo: "texto";
        rotulo: "E-mail";
        valor: { usuario.email };
    };

    campo(senha): {
        tipo: "senha";
        rotulo: "Senha";
    };

    botao(enviar): {
        texto: "Cadastrar";
        ao_clicar: { cadastrar() };
    };
};
```

Declaração de validação:

```nml
validacao(email): {
    campo: @campo.email;
    regra: "formato_email";
    mensagem: "Informe um e-mail válido";
};
```

**Regras ainda a definir**
- [Definir tipos oficiais de campo e suas propriedades.]
- [Definir regras de validação, momento de execução e mensagens.]
- [Definir submissão, estado de erro e associação com Signals.]

## 31. Integração com código externo

**Sintaxe Definitiva**
Declaração de função externa:

```nml
externo(salvar-documento): {
    origem: "aplicacao.documentos";
    funcao: "salvar";
    entrada: [documento];
    saida: resultado;
};
```

Utilização:

```nml
botao(salvar): {
    ao_clicar: { salvar_documento(documento) };
};
```

**Regras ainda a definir**
- [Definir linguagens, APIs e mecanismos de integração suportados.]
- [Definir contratos de entrada e saída, erros e assincronismo.]
- [Definir permissões e limites de execução.]

## 32. Plataforma nativa e backend de renderização

**Sintaxe Definitiva**
Declaração de destino:

```nml
plataforma(alvo): {
    sistema: "zenithos";
    componente: "botao";
    identificador: "botao_padrao";
};
```

Associação de elemento:

```nml
botao(confirmar): {
    plataforma: @plataforma.alvo;
    texto: "Confirmar";
};
```

**Regras ainda a definir**
- [Definir associação entre elementos NML e controles nativos.]
- [Definir compatibilidade, fallback e recursos indisponíveis.]
- [Definir se declarações de plataforma serão opcionais ou obrigatórias.]

## 33. Conversão para HTML e outros destinos

**Sintaxe Definitiva**
A conversão web é solicitada explicitamente por importação de biblioteca:

```nml
importar(web): {
    biblioteca: "nml.web";
};

conversao(html): {
    origem: "Aplicativo.nml";
    destino: "html";
    saida: "build/web";
};
```

A sintaxe acima representa uma solicitação à biblioteca importada; não torna HTML ou DOM dependências do núcleo da NML.

**Regras ainda a definir**
- [Definir API e cobertura da biblioteca web.]
- [Definir destinos adicionais e recursos sem equivalência.]
- [Definir avisos e erros de conversão.]

## 34. Erros sintáticos e validação

**Exemplo de construção sintaticamente suspeita**
```nml
botao(confirmar): {
    largura: 120dp;
    largura: 200dp;
};
```

**Regras ainda a definir**
- [Definir erros sintáticos e semânticos.]
- [Definir tratamento de propriedades duplicadas e desconhecidas.]
- [Definir severidade de erros e avisos.]
- [Definir recuperação do parser e formato dos diagnósticos.]

## 35. Regras lexicais e gramática

**Esqueleto sintático proposto**
```text
DOCUMENTO       = DECLARACAO_CARDINAL ;
DECLARACAO_CARDINAL = "nml", DECLARACAO_RAIZ ;
DECLARACAO_RAIZ = "raiz", IDENTIFICADOR, BLOCO ;
ELEMENTO        = IDENTIFICADOR, "(", IDENTIFICADOR, [ ",", TIPO_DECLARACAO ], ")", ":",
                  ( BLOCO | VALOR, ";" ) ;
BLOCO           = "{", { DECLARACAO | PROPRIEDADE }, "}", ";" ;
DECLARACAO      = ELEMENTO | DECLARACAO_CARDINAL | DECLARACAO_ESPECIAL ;
PROPRIEDADE     = IDENTIFICADOR, ":", VALOR, ";" ;
TIPO_DECLARACAO = "texto" | "inteiro" | "decimal" | "booleano" | "nulo"
                | "cor" | "dimensao" | "duracao" | "lista" | "objeto"
                | "expressao" | "referencia" ;
IDENTIFICADOR   = LETRA, { LETRA | DIGITO | "_" | "-" } ;
VALOR           = STRING | NUMERO | BOOLEANO | NULO | LISTA | OBJETO | EXPRESSAO | REFERENCIA ;
```

A declaração de tipo é opcional e ocupa sempre a segunda posição dos parênteses: `elemento(identificador, tipo)`. O primeiro argumento permanece reservado ao identificador.

**Regras ainda a definir**
- [Definir se os nomes de tipo serão exatamente os listados ou se haverá outros.]
- [Definir se o tipo declarado deve ser validado contra o conteúdo.]
- [Definir o comportamento quando o tipo declarado não corresponder ao conteúdo.]
- [Definir se tipos compostos ou tipos definidos pelo usuário serão permitidos.]
- [Definir sensibilidade a maiúsculas e minúsculas.]
- [Definir palavras reservadas e identificadores permitidos.]
- [Definir comentários, tokens, operadores e precedência.]
- [Revisar e formalizar a gramática em EBNF ou formato equivalente.]
- [Definir ambiguidades e regras de desambiguação.]

## 36. Exemplo completo de uma aplicação

**Exemplo sintático integrado**
```nml
nml aplicacao(exemplo): {
    versao(unico): 1.0;

    janela(principal): {
        titulo: "Contador";
        largura: 360dp;
        altura: 640dp;

        signal(contador): {
            inicial: 0;
        };

        coluna(conteudo): {
            espacamento: 16dp;
            alinhamento: "centro";

            texto(titulo): "Contador NML";
            texto(valor): { contador.valor };

            botao(incrementar): {
                texto(rotulo): "Adicionar";
                ao_clicar: {
                    contador.valor = contador.valor + 1;
                };
            };

            se(contador.valor > 5): {
                texto(aviso): "Você passou de cinco.";
            };
        };
    };
};
```

Este exemplo reúne declarações, propriedades, valores, elementos aninhados, Signal, expressão, evento e condicional. Ele é uma demonstração da proposta sintática, não uma definição das regras de execução.

## 37. Decisões gerais da linguagem

| Decisão | Regra Definitiva |
|---|---|
| A NML é sensível a maiúsculas e minúsculas? | |
| A indentação é significativa? | |
| Atributos/propriedades podem ser repetidos? | |
| Elementos desconhecidos são erro? | |
| A ordem das propriedades importa? | |
| A ordem dos elementos filhos importa? | |
| O documento pode conter mais de uma janela? | |
| Como são tratados recursos ausentes? | |
| Como são tratados recursos não suportados pela plataforma? | |
| Qual é a política de compatibilidade entre versões? | |

## 38. Controle de definição

Marque cada tópico quando a sintaxe e, quando aplicável, suas regras estiverem decididas.

- [x] Estrutura inicial de arquivo e versão — regras de acesso/compatibilidade pendentes
- [x] Elemento raiz — regras estruturais pendentes
- [x] Interface/janela — regras de comportamento pendentes
- [x] Elementos e componentes — catálogo e regras pendentes
- [x] Abertura e fechamento
- [x] Hierarquia — restrições pendentes
- [x] Atributos e propriedades — regras pendentes
- [x] Tipos de valores — validação pendente
- [x] Texto — regras de conteúdo misto pendentes
- [x] Identificadores e referências — escopo e unicidade pendentes
- [x] Comentários — regras de posicionamento pendentes
- [x] Espaços e formatação — regras de interpretação pendentes
- [x] Caracteres especiais — tabela normativa pendente
- [x] Expressões — semântica e operadores pendentes
- [x] Estado — ciclo de vida pendente
- [x] Signals — reatividade pendente
- [x] Eventos — catálogo e execução pendentes
- [x] Condicionais — semântica pendente
- [x] Repetição — semântica pendente
- [x] Layout — modelos e comportamento pendentes
- [x] Estilos — herança e precedência pendentes
- [x] Unidades — conversões pendentes
- [x] Recursos externos — resolução e carregamento pendentes
- [x] Componentes reutilizáveis — escopo e composição pendentes
- [x] Importações — resolução e permissões pendentes
- [x] Acessibilidade — semântica e suporte pendentes
- [x] Responsividade — breakpoints e prioridade pendentes
- [x] Navegação — ciclo de vida pendente
- [x] Animações — execução e interrupção pendentes
- [x] Formulários — validação e submissão pendentes
- [x] Integração com código externo — contratos e permissões pendentes
- [x] Renderização nativa — associação e fallback pendentes
- [x] Conversão para outros destinos — API e cobertura pendentes
- [ ] Erros e validação
- [ ] Gramática formal normativa
- [ ] Exemplo completo validado pelo parser

**Observação:** os exemplos preenchidos propõem uma forma de escrita coerente, mas não tornam automaticamente oficiais as regras de comportamento listadas como pendentes. As decisões em aberto devem ser respondidas antes de a gramática ser considerada normativa e antes da implementação definitiva do parser.
