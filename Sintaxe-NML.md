# Sintaxe da Nebula Markup Language (NML)

> **Documento de definição da linguagem**
>
> Este arquivo reúne as decisões sintáticas que precisam ser tomadas antes da implementação do parser e do núcleo da NML.
>
> **Como preencher:** em cada tópico, observe a **Sintaxe Exemplo** apenas como demonstração de uma possibilidade. Ela não é uma decisão oficial. Escreva sua escolha em **Sintaxe Definitiva**. Você pode alterar completamente os exemplos, combinar ideias ou definir uma forma própria.
>
> **Regra:** nenhuma sintaxe será considerada oficial até ser escrita na seção correspondente de **Sintaxe Definitiva**.

---

## 1. Identidade e extensão dos arquivos

Defina a extensão dos arquivos, o nome oficial da linguagem, a versão da sintaxe e se haverá uma declaração de versão obrigatória no início do documento.

**Sintaxe Exemplo**
```nml
<!-- arquivo: janela.nml -->
<nml versao="1.0">
</nml>
```

**Sintaxe Definitiva**
```nml
nml programa-base(base): {
    arquivo(unico): janela.nml;
    versao(multiplo): 1.0;
};
quando se tem mais de uma informação, obriga chaves. ou seja:
nml programa-base: {
    arquivo(multiplo): {
        janela.nml;
        interface.nml;
    }
arquivo: Diz quais arquivos podem acessar a interface gráfica, sinonimos: arq.
§1 dentre parênteses, define se é unico ou mais de um.
§2 "unico" apenas aquele proprio arquivo pode enxergar o que tem ali dentro
§3 "multiplo" mais de 1 arquivo pode ver o que tem ali dentro
§4 "todas", todos os arquivos podem acessar aquela pagina.
versao: Diz quais versões podem suportar aquela pagina. Caso uma versão diferente daquela seja colocada ali, o sistema responde erro 404. sinonimos: vers
§1 dentre parenteses, define se apenas uma versão pode ser aceita pela pagina
§2 "unico" apenas a versao que for declarada pode ser carregar a pagina
§3 "multiplo" mais de uma versao declarada pode carregar.
§4 "todas", todas as versões disponiveis podem carregar a pagina
```

## 2. Elemento raiz do documento

Defina se todo arquivo deve possuir um elemento raiz, qual será seu nome e se um arquivo poderá conter mais de uma interface.

**Sintaxe Exemplo**
```nml
<interface>
    ...
</interface>
```

**Sintaxe Definitiva**
```nml
nml raiz(nome): {
};
```

## 3. Declaração de uma interface ou janela

Defina como declarar uma interface, janela, tela ou superfície visual. Determine quais informações são obrigatórias, como nome, título, dimensão inicial e identificador.

**Sintaxe Exemplo**
```nml
<janela nome="Principal" titulo="Meu aplicativo">
    ...
</janela>
```

**Sintaxe Definitiva**
```nml
janela(nome): {
};
```

## 4. Elementos e componentes

Defina como escrever elementos visuais: botão, texto, campo, imagem, contêiner, lista, tabela, menu e outros. Determine se os nomes serão palavras reservadas, nomes livres ou componentes registrados.

**Sintaxe Exemplo**
```nml
<coluna>
    <texto>Olá, mundo!</texto>
    <botao>Continuar</botao>
</coluna>
```

**Sintaxe Definitiva**
```nml
nml raiz(teste): {
    coluna(nome): {
        texto(nome): "";
        botao(nome): {};
    };
};
```

## 5. Abertura, fechamento e elementos vazios

Defina como abrir e fechar elementos, se o fechamento é obrigatório e como representar elementos sem conteúdo interno.

**Sintaxe Exemplo**
```nml
<texto>Conteúdo</texto>
<imagem origem="logo.png" />
```

**Sintaxe Definitiva**
```nml
para abrir um elemento cardeal(que é obrigatorio) sempre se inicia com "nml", se a palavra chave nao comeca com nml, nao é cardeal.
sempre se abre com ": {", sempre se fecha com "};" isso é obrigatório.
apos o elemento chave, e antes da abertura. tem os parenteses, que serve para colocar o nome, é a forma de identificação, OBRIGATORIA.
em elementos vazios, sem informação, eles nao aparecem na interface.
```

## 6. Hierarquia e aninhamento

Defina como elementos filhos são declarados, quais elementos podem conter outros e se existem limites ou restrições de hierarquia.

**Sintaxe Exemplo**
```nml
<pagina>
    <cabecalho>
        <texto>Início</texto>
    </cabecalho>
    <conteudo>
        <botao>Salvar</botao>
    </conteudo>
</pagina>
```

**Sintaxe Definitiva**
```nml
nml raiz(teste): {
    cabecalho(cabecalho): {
        texto(texto): "Olá";
        };
    conteudo(conteudo): {
        botao(botao): "salvar";
        };
};
```

## 7. Atributos e propriedades

Defina como configurar elementos. Determine a sintaxe de nomes, valores, separadores, atributos obrigatórios, atributos opcionais, valores padrão e atributos desconhecidos.

**Sintaxe Exemplo**
```nml
<botao texto="Salvar" largura="120" habilitado="verdadeiro" />
```

**Sintaxe Definitiva**
```nml
[Defina a sintaxe e as regras dos atributos/propriedades.]
```

## 8. Tipos de valores

Defina quais tipos podem aparecer em atributos e propriedades: texto, inteiro, decimal, booleano, nulo, cor, dimensão, duração, referência, lista ou outros. Defina também a conversão e validação de cada tipo.

**Sintaxe Exemplo**
```nml
<caixa
    nome="painel"
    largura={320}
    visivel={verdadeiro}
    opacidade={0.8}
    cor="#202020"
/>
```

**Sintaxe Definitiva**
```nml
[Defina os tipos de valores, literais e suas regras.]
```

## 9. Texto e conteúdo textual

Defina como escrever textos visíveis, se texto puro é permitido entre elementos, como inserir quebras de linha e como misturar texto com elementos filhos.

**Sintaxe Exemplo**
```nml
<texto>
    Este é um texto.
    <destaque>Este trecho tem destaque.</destaque>
</texto>
```

**Sintaxe Definitiva**
```nml
[Defina conteúdo textual, texto misto e quebras de linha.]
```

## 10. Identificadores e referências entre elementos

Defina como identificar elementos individualmente e como referenciar um elemento a partir de outro. Determine unicidade, escopo e comportamento para referências inexistentes.

**Sintaxe Exemplo**
```nml
<campo id="nome_usuario" />
<rotulo alvo="nome_usuario">Nome</rotulo>
```

**Sintaxe Definitiva**
```nml

```

## 11. Comentários

Defina a sintaxe de comentários de uma linha e de múltiplas linhas, se ambos existirem, e se comentários podem aparecer em qualquer posição.

**Sintaxe Exemplo**
```nml
<!-- Comentário de uma linha -->

<!--
Comentário de várias linhas.
-->
```

**Sintaxe Definitiva**
```nml
[Defina os delimitadores e as regras dos comentários.]
```

## 12. Espaços, tabulações e formatação

Defina se espaços e quebras de linha são ignorados, preservados ou tratados de forma diferente em conteúdo textual e entre elementos. Defina se a indentação tem algum significado.

**Sintaxe Exemplo**
```nml
<coluna>
    <texto>Primeiro</texto>
    <texto>Segundo</texto>
</coluna>
```

**Sintaxe Definitiva**
```nml
[Defina o tratamento de espaços, linhas e indentação.]
```

## 13. Caracteres especiais e escapes

Defina como representar caracteres reservados, aspas, barras, tabulações, quebras de linha e caracteres Unicode dentro de textos e atributos.

**Sintaxe Exemplo**
```nml
<texto>Ele disse: "Olá!"</texto>
<texto>Linha 1\nLinha 2</texto>
```

**Sintaxe Definitiva**
```nml
[Defina escapes, caracteres reservados e Unicode.]
```

## 14. Expressões e valores dinâmicos

Defina se a linguagem aceita expressões, cálculos, concatenação, referências a variáveis ou chamadas de funções dentro de atributos e conteúdos.

**Sintaxe Exemplo**
```nml
<texto conteudo={usuario.nome} />
<texto conteudo={"Total: " + total} />
```

**Sintaxe Definitiva**
```nml
[Defina a sintaxe de expressões e onde elas podem ser usadas.]
```

## 15. Variáveis e estado da interface

Defina como declarar estados e variáveis associados à interface, seu escopo, inicialização, alteração e ciclo de vida.

**Sintaxe Exemplo**
```nml
<estado nome="contador" valor={0} />
<texto conteudo={contador} />
```

**Sintaxe Definitiva**
```nml
[Defina declaração, escopo e atualização de estado.]
```

## 16. Signals e reatividade

Defina a sintaxe oficial de Signals: como declarar, ler e atualizar um Signal; como elementos se inscrevem nele; quando a interface é atualizada; e como evitar atualizações desnecessárias. Esclareça se Signals são diferentes de variáveis comuns.

**Sintaxe Exemplo**
```nml
<signal nome="contador" inicial={0} />

<texto conteudo={contador.valor} />
<botao ao_clicar={contador.valor = contador.valor + 1}>
    Incrementar
</botao>
```

**Sintaxe Definitiva**
```nml
[Defina declaração, leitura, escrita, assinatura e atualização de Signals.]
```

## 17. Eventos e ações do usuário

Defina como declarar eventos de interação, como clique, toque, teclado, alteração de campo, foco, seleção e submissão. Determine como associar uma ação a um evento e como passar argumentos.

**Sintaxe Exemplo**
```nml
<botao ao_clicar={salvar}>
    Salvar
</botao>
```

**Sintaxe Definitiva**
```nml
[Defina eventos, manipuladores, argumentos e ciclo de execução.]
```

## 18. Condicionais

Defina como exibir ou remover elementos de acordo com condições, incluindo a sintaxe de alternativas e o comportamento quando a condição muda.

**Sintaxe Exemplo**
```nml
<se condicao={usuario.autenticado}>
    <texto>Bem-vindo!</texto>
</se>
< senao>
    <texto>Entre na sua conta.</texto>
</senao>
```

**Sintaxe Definitiva**
```nml
[Defina condicionais, alternativas e atualização dinâmica.]
```

## 19. Repetição e listas dinâmicas

Defina como repetir elementos para coleções, como acessar o item e o índice, como identificar cada item e como tratar listas vazias e alterações na coleção.

**Sintaxe Exemplo**
```nml
<para cada="produto" em={produtos}>
    <texto conteudo={produto.nome} />
</para>
```

**Sintaxe Definitiva**
```nml
[Defina repetição, coleção, item, índice e identidade dos itens.]
```

## 20. Layout e posicionamento

Defina como organizar elementos visualmente: direção, alinhamento, espaçamento, margens, dimensões, limites, posicionamento, rolagem e redimensionamento. Determine se haverá modelos de layout próprios.

**Sintaxe Exemplo**
```nml
<coluna espacamento={12} alinhamento="centro">
    <texto>Topo</texto>
    <linha>
        <botao>Cancelar</botao>
        <botao>Confirmar</botao>
    </linha>
</coluna>
```

**Sintaxe Definitiva**
```nml
[Defina propriedades, unidades e modelos de layout.]
```

## 21. Aparência e estilos

Defina como configurar cores, fundos, bordas, cantos, sombras, fontes, tamanhos de texto, transparência, temas e estados visuais. Determine se estilos ficam nos próprios elementos, em blocos separados ou em arquivos externos.

**Sintaxe Exemplo**
```nml
<estilo nome="botao_principal">
    fundo: "#3157D5";
    texto: "#FFFFFF";
    raio: 8;
</estilo>

<botao estilo="botao_principal">Continuar</botao>
```

**Sintaxe Definitiva**
```nml
[Defina declaração, aplicação, herança e precedência de estilos.]
```

## 22. Dimensões, unidades e medidas

Defina unidades disponíveis e seus significados: pixels lógicos, unidades independentes de densidade, porcentagem, medidas relativas, limites e valores automáticos. Determine como números sem unidade serão interpretados.

**Sintaxe Exemplo**
```nml
<caixa largura="320px" altura="50%" espacamento="12dp" />
```

**Sintaxe Definitiva**
```nml
[Defina unidades, conversões e valores padrão.]
```

## 23. Recursos externos e arquivos

Defina como referenciar imagens, ícones, fontes, áudio, vídeo e outros recursos. Determine caminhos relativos, diretórios permitidos, carregamento, recursos ausentes e segurança.

**Sintaxe Exemplo**
```nml
<imagem origem="recursos/logo.png" descricao="Logotipo" />
```

**Sintaxe Definitiva**
```nml
[Defina referências, caminhos, tipos de recurso e carregamento.]
```

## 24. Componentes reutilizáveis e parâmetros

Defina se desenvolvedores poderão criar componentes próprios, como declará-los, receber parâmetros, fornecer conteúdo interno e reutilizá-los. Determine escopo e regras de composição.

**Sintaxe Exemplo**
```nml
<componente nome="BotaoAcao">
    <parametro nome="rotulo" tipo="texto" />
    <botao><conteudo de="rotulo" /></botao>
</componente>

<BotaoAcao rotulo="Salvar" />
```

**Sintaxe Definitiva**
```nml
[Defina componentes, parâmetros, slots/conteúdo e reutilização.]
```

## 25. Importações e módulos

Defina como importar componentes, bibliotecas, recursos e arquivos NML. Determine a resolução de caminhos, nomes, conflitos, visibilidade e dependências cíclicas.

**Sintaxe Exemplo**
```nml
<importar arquivo="componentes/botao.nml" />
<importar biblioteca="nml.controles" />
```

**Sintaxe Definitiva**
```nml
[Defina importações, módulos, resolução e visibilidade.]
```

## 26. Acessibilidade e semântica

Defina como informar rótulos acessíveis, descrições, papéis semânticos, estados, ordem de foco, navegação por teclado e alternativas para conteúdo visual.

**Sintaxe Exemplo**
```nml
<botao rotulo_acessivel="Salvar documento">
    <icone nome="salvar" />
</botao>
```

**Sintaxe Definitiva**
```nml
[Defina atributos semânticos e de acessibilidade.]
```

## 27. Responsividade e adaptação de tela

Defina como a interface reage a diferentes tamanhos, orientações, densidades e capacidades de tela. Determine se haverá pontos de quebra, regras condicionais de dispositivo ou medidas fluidas.

**Sintaxe Exemplo**
```nml
<layout>
    <para_tela tipo="estreita">
        ...
    </para_tela>
    <para_tela tipo="larga">
        ...
    </para_tela>
</layout>
```

**Sintaxe Definitiva**
```nml
[Defina adaptação, breakpoints e regras por ambiente.]
```

## 28. Navegação entre telas

Defina como declarar telas, rotas, navegação, retorno, parâmetros de rota e passagem de dados entre telas.

**Sintaxe Exemplo**
```nml
<tela nome="Inicio">
    <botao ao_clicar={navegar("Perfil")}>Abrir perfil</botao>
</tela>
```

**Sintaxe Definitiva**
```nml
[Defina telas, rotas, navegação e passagem de parâmetros.]
```

## 29. Animações e transições

Defina se haverá animações, quais propriedades podem ser animadas, duração, atraso, curva de movimento, estados e eventos de início/fim.

**Sintaxe Exemplo**
```nml
<transicao propriedade="opacidade" duracao="200ms" curva="suave" />
```

**Sintaxe Definitiva**
```nml
[Defina animações, transições, unidades de tempo e comportamento.]
```

## 30. Formulários e validação de entrada

Defina campos de entrada, tipos, valores, obrigatoriedade, validação, mensagens de erro, submissão e agrupamento de campos.

**Sintaxe Exemplo**
```nml
<formulario ao_enviar={cadastrar}>
    <campo tipo="texto" nome="email" obrigatorio={verdadeiro} />
    <campo tipo="senha" nome="senha" />
    <botao tipo="submit">Cadastrar</botao>
</formulario>
```

**Sintaxe Definitiva**
```nml
[Defina formulários, campos, validações e submissão.]
```

## 31. Integração com código externo

Defina se NML poderá chamar funções ou serviços implementados fora dela, como declarar contratos, passar valores e receber resultados. Esclareça os limites entre markup e lógica de aplicação.

**Sintaxe Exemplo**
```nml
<acao nome="salvar" executar="aplicacao.documentos.salvar" />
```

**Sintaxe Definitiva**
```nml
[Defina pontos de integração e limites de execução.]
```

## 32. Plataforma nativa e backend de renderização

Defina como a NML identifica recursos nativos, como componentes são associados aos controles do sistema operacional e o que acontece quando um recurso não existe na plataforma. A sintaxe não deve pressupor HTML ou DOM.

**Sintaxe Exemplo**
```nml
<plataforma alvo="zenithos">
    <botao nativo="botao_padrao">Executar</botao>
</plataforma>
```

**Sintaxe Definitiva**
```nml
[Defina alvo, associação nativa, compatibilidade e fallback.]
```

## 33. Conversão para HTML e outros destinos

Defina se a conversão para HTML será uma biblioteca explicitamente importada, quais recursos serão convertidos, como incompatibilidades serão reportadas e se haverá outros destinos. A conversão não deve ser presumida como parte obrigatória do núcleo nativo.

**Sintaxe Exemplo**
```nml
<importar biblioteca="nml.web" />
<web:converter origem="Aplicativo.nml" destino="web" />
```

**Sintaxe Definitiva**
```nml
[Defina se haverá conversão, como ativá-la e quais destinos serão suportados.]
```

## 34. Erros sintáticos e validação

Defina o que torna um documento inválido: elemento não fechado, atributo duplicado, tipo incorreto, propriedade desconhecida, hierarquia proibida, referência inexistente e expressão inválida. Determine se avisos e erros serão distintos.

**Sintaxe Exemplo**
```nml
<botao largura="grande" largura="pequena">
    Salvar
</botao>
```

**Sintaxe Definitiva**
```nml
[Defina regras de validade, erros, avisos e recuperação.]
```

## 35. Regras lexicais e gramática

Defina regras formais para identificadores, palavras reservadas, maiúsculas/minúsculas, números, strings, delimitadores, operadores, comentários e precedência de expressões. Determine se a gramática será publicada em EBNF ou formato equivalente.

**Sintaxe Exemplo**
```text
IDENTIFICADOR = LETRA, { LETRA | DIGITO | "_" };
ATRIBUTO = IDENTIFICADOR, "=" , VALOR;
```

**Sintaxe Definitiva**
```text
[Escreva ou descreva as regras lexicais e a gramática normativa.]
```

## 36. Exemplo completo de uma aplicação

Depois de definir os tópicos anteriores, escreva um documento NML completo que demonstre a composição de uma interface real: janela, layout, textos, campos, botões, estado, Signals, eventos, condicionais, repetição, estilos e recursos.

**Sintaxe Exemplo**
```nml
<aplicacao>
    <janela titulo="Exemplo">
        <coluna>
            <texto>Olá!</texto>
            <botao>Continuar</botao>
        </coluna>
    </janela>
</aplicacao>
```

**Sintaxe Definitiva**
```nml
[Escreva aqui um exemplo completo usando exclusivamente as decisões definitivas.]
```

---

## 37. Decisões gerais da linguagem

Use este espaço para registrar decisões que afetam vários tópicos.

| Decisão | Sintaxe/Regra Definitiva |
|---|---|
| A NML é sensível a maiúsculas e minúsculas? | [Definir] |
| A indentação é significativa? | [Definir] |
| Atributos podem ser repetidos? | [Definir] |
| Elementos desconhecidos são erro? | [Definir] |
| A ordem dos atributos importa? | [Definir] |
| A ordem dos elementos filhos importa? | [Definir] |
| O documento pode conter mais de uma janela? | [Definir] |
| Como são tratados recursos ausentes? | [Definir] |
| Como são tratados recursos não suportados pela plataforma? | [Definir] |
| Qual é a política de compatibilidade entre versões? | [Definir] |

## 38. Controle de definição

Marque cada tópico somente quando a sintaxe definitiva estiver decidida e os casos especiais estiverem descritos.

- [ ] Identidade e extensão
- [ ] Elemento raiz
- [ ] Interface/janela
- [ ] Elementos e componentes
- [ ] Abertura e fechamento
- [ ] Hierarquia
- [ ] Atributos e propriedades
- [ ] Tipos de valores
- [ ] Texto
- [ ] Identificadores e referências
- [ ] Comentários
- [ ] Espaços e formatação
- [ ] Caracteres especiais
- [ ] Expressões
- [ ] Estado
- [ ] Signals
- [ ] Eventos
- [ ] Condicionais
- [ ] Repetição
- [ ] Layout
- [ ] Estilos
- [ ] Unidades
- [ ] Recursos externos
- [ ] Componentes reutilizáveis
- [ ] Importações
- [ ] Acessibilidade
- [ ] Responsividade
- [ ] Navegação
- [ ] Animações
- [ ] Formulários
- [ ] Integração com código externo
- [ ] Renderização nativa
- [ ] Conversão para outros destinos
- [ ] Erros e validação
- [ ] Gramática formal
- [ ] Exemplo completo

**Critério para considerar a definição pronta:** todos os tópicos aplicáveis possuem uma sintaxe definitiva, exemplos válidos e inválidos, regras de validação e nenhuma ambiguidade conhecida. Tópicos que não farão parte da NML devem ser marcados explicitamente como "não suportado nesta versão", em vez de permanecerem indefinidos.
