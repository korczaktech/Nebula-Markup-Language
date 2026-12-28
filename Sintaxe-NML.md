# Sintaxe oficial da Nebula Markup Language (NML)

**Organização:** Korczak Technologies  
**Extensão:** .nml  
**Implementação:** 100% na linguagem Nebula, neste repositório separado da linguagem Nebula  
**Prioridade:** interfaces nativas, especialmente ZenithOS

## 1. Identidade e separação das linguagens

NML (Nebula Markup Language) é uma linguagem de marcação para descrever documentos, elementos e interfaces. Nebula é uma linguagem de programação diferente, mantida no repositório korczaktech/Nebula. A implementação da NML será escrita em Nebula, mas NML e Nebula possuem sintaxes, gramáticas, compiladores e responsabilidades distintas.

O núcleo da NML prioriza interfaces nativas, layout determinístico e reatividade por Signals. HTML, DOM e CSS não são dependências do núcleo. A geração web pertence a uma biblioteca opcional que deve ser importada e chamada explicitamente.

## 2. Convenções

- Todo elemento possui identificador obrigatório.
- O tipo de conteúdo é opcional e ocupa o segundo argumento.
- Blocos iniciam com dois-pontos e chave de abertura e terminam com chave de fechamento e ponto e vírgula.
- Declarações simples terminam com ponto e vírgula.
- Propriedades não são elementos e não recebem identificador.
- A indentação é visual e não altera a estrutura.
- A ordem dos elementos filhos é preservada.
- Palavras-chave são minúsculas e identificadores diferenciam maiúsculas de minúsculas.
- Documentos são codificados em UTF-8.

## 3. Estrutura do documento

Todo documento completo contém exatamente uma declaração cardinal e uma raiz.

~~~nml
nml raiz(aplicacao): {
    janela(principal): {
        titulo: "Minha aplicação";
        largura: 800dp;
        altura: 600dp;
    };
};
~~~

A declaração cardinal identifica o documento. A raiz contém as declarações de primeiro nível. Não pode haver conteúdo antes da raiz, exceto espaços e comentários.

## 4. Metadados e versão

~~~nml
nml raiz(aplicacao): {
    arquivo(unico): "janela.nml";
    versao(unico): "1.0.0";
};
~~~

Qualificadores aceitos: unico, multiplo e todas. Abreviações: arquivo pode ser arq; versao pode ser vers. Metadados são permitidos somente no nível raiz. Versão é texto para preservar versões semânticas. Versão incompatível gera diagnóstico específico de compatibilidade.

## 5. Elementos e declaração opcional de tipo

Formas gerais:

~~~nml
elemento(identificador): { ... };
elemento(identificador): valor;
elemento(identificador): {};

elemento(identificador, tipo): { ... };
elemento(identificador, tipo): valor;
elemento(identificador, tipo): {};
~~~

O primeiro argumento identifica a instância. O segundo argumento, opcional, declara a categoria esperada do conteúdo. Ele não altera o nome do elemento nem substitui seu identificador.

Tipos de conteúdo padronizados:
- texto
- inteiro
- decimal
- booleano
- nulo
- cor
- dimensao
- duracao
- lista
- objeto
- expressao
- referencia

Exemplos:

~~~nml
painel(principal, objeto): {
    titulo: "Painel";
    visivel: verdadeiro;
};

texto(mensagem, texto): "Olá, mundo!";
texto(resultado, expressao): { usuario.nome + " - " + usuario.id };
lista(produtos, lista): ["teclado", "mouse"];
configuracoes(configs): { principal: "padrao"; };
configuracao(aplicacao, referencia): @configs.principal;
~~~

Quando omitido, o tipo é inferido pela forma sintática do valor. Quando informado, deve corresponder à categoria do conteúdo. Não há conversão implícita.

## 6. Elementos e propriedades

Elementos formam a árvore estrutural. Propriedades são pares nome e valor declarados dentro do bloco.

~~~nml
botao(confirmar): {
    largura: 160dp;
    altura: 44dp;
    habilitado: verdadeiro;
    rotulo: "Confirmar";
    configuracao: {
        alinhamento: "centro";
        visivel: verdadeiro;
    };
};
~~~

Objetos são valores compostos por propriedades; não são elementos e não possuem identificador de elemento. A gramática distingue objeto, expressão e bloco de elemento pelo contexto e pelas regras formais.

## 7. Valores

| Categoria | Forma |
|---|---|
| Texto | string entre aspas duplas |
| Inteiro | número sem parte fracionária |
| Decimal | número com ponto decimal |
| Booleano | verdadeiro ou falso |
| Nulo | nulo |
| Cor | texto em formato de cor aceito |
| Dimensão | número seguido de px, dp ou % |
| Duração | número seguido de ms ou s |
| Lista | valores separados por vírgula entre colchetes |
| Objeto | propriedades entre chaves |
| Expressão | expressão entre chaves |
| Referência | caminho iniciado por @ |

Um identificador sem `@` em posição de valor é um símbolo literal, usado para aliases e seletores declarativos. Ele não é uma referência e não constitui uma décima terceira categoria de tipo. Referências a elementos e membros usam `@caminho`. O primeiro segmento é resolvido no escopo local e, depois, nos escopos ancestrais; os segmentos seguintes percorrem membros do elemento ou objeto encontrado. Palavras reservadas também podem nomear propriedades quando aparecem imediatamente antes de `:` (por exemplo, `para: 1;`); `senao` permanece reservado para a estrutura condicional. O namespace especial `@componente.nome` resolve componentes registrados pelo identificador declarado em `componente(nome)`. Para arquivos importados, o alias declarado em `como: alias;` funciona como namespace: `@alias.membro` resolve membros declarados na raiz do módulo importado.

Cores literais aceitas: `#RGB`, `#RRGGBB` e `#RRGGBBAA`.

## 8. Texto, expressões e referências

~~~nml
texto(mensagem): "Este é um texto.";
texto(saudar): { "Olá, " + usuario.nome };
campo(nome): {};
botao(salvar): {
    alvo: @nome;
};
~~~

Expressões NML possuem gramática própria. Não são trechos de código Nebula. Referências são resolvidas pela tabela de símbolos e pelo escopo.

## 9. Comentários e escapes

~~~nml
// Comentário de linha.

/*
Comentário de bloco.
*/

texto(exemplo): "Ele disse: \"Olá!\"";
texto(linhas): "Linha 1\nLinha 2";
texto(barra): "C:\\arquivos\\imagem.png";
~~~

Escapes aceitos: barra n, barra t, barra r, aspas duplas escapadas e barra invertida escapada. Comentários de bloco não são aninháveis. String não terminada ou escape desconhecido é erro léxico.

## 10. Estado e Signals

~~~nml
estado(contador): {
    inicial: 0;
};

signal(valor): {
    inicial: 0;
};

texto(resultado): { valor.valor };

botao(incrementar): {
    ao_clicar: {
        valor.valor = valor.valor + 1;
    };
};
~~~

Estado representa armazenamento mutável local. Signal representa um valor observável e reativo. A leitura de Signal registra dependência; a escrita invalida as expressões dependentes e provoca atualização incremental.

## 11. Eventos

~~~nml
botao(confirmar): {
    ao_clicar: { confirmar() };
};

campo(nome): {
    ao_alterar: { atualizar_nome(valor) };
    ao_receber_foco: { destacar_campo() };
    ao_perder_foco: { validar_nome() };
};
~~~

Eventos são propriedades associadas ao contrato do elemento nativo. Evento não suportado pelo elemento é erro semântico.

## 12. Condicionais e repetição

~~~nml
se(usuario.autenticado): {
    texto(boas_vindas): "Bem-vindo!";
};
senao: {
    texto(aviso): "Entre na sua conta.";
};

para(produto em produtos): {
    texto(nome_produto): { produto.nome };
};

para((produto, indice) em produtos): {
    texto(item): { indice + " - " + produto.nome };
};
~~~

Senao associa-se ao se imediatamente anterior ainda sem alternativa, no mesmo bloco. Para cria escopo local por iteração; a ordem da coleção é preservada.

## 13. Layout e medidas

~~~nml
coluna(conteudo): {
    largura: 100%;
    altura: automatico;
    espacamento: 12dp;
    alinhamento: "centro";
    distribuicao: "inicio";

    linha(acoes): {
        espacamento: 8dp;
        botao(cancelar): {};
        botao(confirmar): {};
    };
};
~~~

Unidades: px, dp, %, ms e s. Palavras especiais: automatico, minimo e maximo. dp é unidade lógica, px é pixel do destino e percentual é relativo ao contêiner de referência.

## 14. Estilos

~~~nml
estilo(botao_principal): {
    fundo: "#3157D5";
    cor_texto: "#FFFFFF";
    raio: 8dp;
    fonte_tamanho: 16dp;
    opacidade: 1;
};

botao(confirmar): {
    estilo: @botao_principal;
    texto: "Continuar";
};
~~~

Precedência: propriedade explícita do elemento, estilo referenciado, padrão do componente e padrão da plataforma. Não há herança automática geral.

## 15. Recursos externos

~~~nml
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
~~~

Caminhos são relativos ao documento declarante e devem permanecer dentro das raízes de recursos autorizadas.

## 16. Componentes reutilizáveis

~~~nml
componente(botao_acao): {
    parametro(rotulo): {
        tipo: texto;
    };

    botao(botao_interno): {
        texto(texto_interno): { rotulo };
    };
};

instancia(salvar): {
    componente: @componente.botao_acao;
    parametros: {
        rotulo: "Salvar";
    };
};
~~~

Cada instância possui escopo independente. Parâmetros são validados. Ciclos de componentes são rejeitados.

## 17. Importações

~~~nml
importar(componentes): {
    arquivo: "componentes/botoes.nml";
};

importar(controles): {
    biblioteca: "nml.controles";
};

importar(botao_externo): {
    arquivo: "componentes/botao.nml";
    como: botao;
};
~~~

Arquivos são resolvidos relativamente ao documento. Bibliotecas são resolvidas pelo catálogo do ambiente. Ciclos de importação são erros.

## 18. Acessibilidade e responsividade

~~~nml
botao(salvar): {
    acessibilidade: {
        rotulo: "Salvar documento";
        descricao: "Salva as alterações atuais";
        papel: "botao";
    };
};

adaptacao(telas): {
    condicao: { janela.largura < 600dp };
    aplicar: {
        coluna(conteudo): {
            espacamento: 8dp;
        };
    };
};
~~~

O backend mapeia informações de acessibilidade para a plataforma. Adaptações são aplicadas em ordem de declaração; a última declaração aplicável prevalece para a mesma propriedade.

## 19. Navegação e animações

~~~nml
tela(inicio): {
    titulo: "Início";
};

tela(perfil): {
    titulo: "Perfil";
};

rota(perfil_rota): {
    destino: @perfil;
    parametro: usuario_id;
};

animacao(entrada): {
    propriedade: "opacidade";
    de: 0;
    para: 1;
    duracao: 200ms;
    atraso: 0ms;
    curva: "suave";
};
~~~

Rotas devem apontar para telas existentes. Durações de animação não podem ser negativas. O backend respeita preferências de movimento reduzido.

## 20. Formulários e integrações externas

~~~nml
formulario(cadastro): {
    campo(email): {
        tipo: "texto";
        rotulo: "E-mail";
        valor: { usuario.email };
    };

    botao(enviar): {
        texto: "Cadastrar";
        ao_clicar: { cadastrar() };
    };
};

externo(salvar_documento): {
    origem: "aplicacao.documentos";
    funcao: "salvar";
    entrada: [documento];
    saida: resultado;
};
~~~

Integrações externas são fronteiras explícitas, autorizadas pelo ambiente. A NML não executa código arbitrário a partir de strings.

## 21. Backend nativo e conversão web

~~~nml
plataforma(alvo): {
    sistema: "zenithos";
    componente: "botao";
    identificador: "botao_padrao";
};

importar(web): {
    biblioteca: "nml.web";
};

conversao(html): {
    origem: "Aplicativo.nml";
    destino: "html";
    saida: "build/web";
};
~~~

O backend nativo cria controles por APIs da plataforma. O núcleo não conhece HTML. A conversão web exige importação da biblioteca e chamada explícita; não é automática.

## 22. Exemplo integrado

~~~nml
nml raiz(contador): {
    versao(unico): "1.0.0";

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
~~~

## 23. Documentos complementares

- Gramatica-Formal-NML.md: tokens, EBNF e desambiguação.
- Especificacao-Tecnica-NML.md: semântica, tipos, escopos, Signals e layout.
- Arquitetura-Tecnica-NML.md: camadas e implementação em Nebula.
- Diagnosticos-e-Validacao-NML.md: códigos de erro e comportamento fail-fast do parser.
- Plano-de-Testes-NML.md: testes e critérios de aceitação.
- Roadmap-Oficial-NML.md: fases e distribuição do trabalho.

O lexer, parser, AST e validador da Fase 1 estão implementados em Nebula. Runtime visual, Signals, layout e backend nativo ainda não estão implementados e pertencem à Fase 2.
