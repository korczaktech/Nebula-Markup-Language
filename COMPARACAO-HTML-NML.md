# Inventário comparativo de palavras-chave — HTML Living Standard × NML

**Projeto:** Nebula Markup Language (NML)  
**Organização:** Korczak Technologies  
**Data da referência externa:** 28/12/2026  
**Referência normativa:** WHATWG HTML Living Standard — *Edition for Web Developers*, atualizada em 21/12/2026.  
**Objetivo:** registrar o vocabulário estrutural do HTML moderno e o vocabulário atualmente definido/documentado na NML, para orientar a comparação de cobertura e a evolução da linguagem.

> **Importante sobre o termo “palavra-chave”:** HTML não possui uma lista de palavras reservadas equivalente à de uma linguagem de programação. Seu vocabulário é formado principalmente por nomes de elementos (tags), atributos, atributos de eventos e valores enumerados. Na NML, por outro lado, há palavras realmente reservadas pelo lexer, palavras contextuais e nomes de elementos/propriedades que continuam sendo identificadores comuns. Este documento separa essas categorias para não declarar como reservada uma palavra que o compilador não reserva.

---

## 1. HTML moderno — referência completa do vocabulário estrutural

A lista abaixo segue o índice oficial do WHATWG HTML Living Standard consultado em 28/12/2026. Ela cobre elementos HTML conformes, atributos HTML definidos no índice, atributos globais e atributos de manipuladores de eventos. Não inclui recursos obsoletos, atributos proprietários de navegadores nem o vocabulário completo de CSS, JavaScript, SVG ou MathML.

### 1.1 Elementos HTML

**Documento e metadados**

`html`, `head`, `title`, `base`, `link`, `meta`, `style`, `script`, `noscript`, `template`.

**Estrutura semântica e seções**

`body`, `header`, `footer`, `main`, `nav`, `section`, `article`, `aside`, `search`, `address`, `hgroup`, `h1`, `h2`, `h3`, `h4`, `h5`, `h6`.

**Blocos, listas e agrupamento**

`div`, `p`, `hr`, `pre`, `blockquote`, `ol`, `ul`, `menu`, `li`, `dl`, `dt`, `dd`, `figure`, `figcaption`.

**Texto e semântica inline**

`a`, `abbr`, `b`, `bdi`, `bdo`, `br`, `cite`, `code`, `data`, `dfn`, `em`, `i`, `kbd`, `mark`, `q`, `rp`, `rt`, `ruby`, `s`, `samp`, `small`, `span`, `strong`, `sub`, `sup`, `time`, `u`, `var`, `wbr`, `del`, `ins`.

**Mídia, imagens e conteúdo incorporado**

`area`, `audio`, `canvas`, `embed`, `iframe`, `img`, `map`, `object`, `picture`, `source`, `track`, `video`.

**Formulários e controles**

`button`, `datalist`, `fieldset`, `form`, `input`, `label`, `legend`, `meter`, `optgroup`, `option`, `output`, `progress`, `select`, `selectedcontent`, `textarea`.

**Tabelas**

`table`, `caption`, `colgroup`, `col`, `thead`, `tbody`, `tfoot`, `tr`, `th`, `td`.

**Interação e componentes**

`details`, `summary`, `dialog`, `slot`.

**Vocabulários incorporados e extensíveis**

- `svg`: elemento-raiz do namespace SVG incorporado em HTML. Os elementos e atributos internos pertencem à especificação SVG, não à lista de elementos HTML.
- `math`: elemento-raiz do namespace MathML incorporado em HTML. Os elementos e atributos internos pertencem à especificação MathML.
- Custom elements autônomos: nomes definidos por aplicações, seguindo as regras de custom elements. Não formam uma lista fechada do HTML.

### 1.2 Atributos HTML definidos pelo padrão

A lista reúne os nomes distintos de atributos apresentados no índice WHATWG, sem repetir atributos que podem aparecer em mais de um elemento. A presença de um nome nesta lista não significa que ele seja válido em qualquer elemento: a aplicabilidade depende do elemento e das regras normativas.

`abbr`, `accept`, `accept-charset`, `accesskey`, `action`, `allow`, `allowfullscreen`, `alpha`, `alt`, `as`, `async`, `autocapitalize`, `autocomplete`, `autocorrect`, `autofocus`, `autoplay`, `blocking`, `charset`, `checked`, `cite`, `class`, `closedby`, `color`, `colorspace`, `cols`, `colspan`, `command`, `commandfor`, `content`, `contenteditable`, `controls`, `coords`, `crossorigin`, `customelementregistry`, `data`, `datetime`, `decoding`, `default`, `defer`, `dir`, `dirname`, `disabled`, `download`, `draggable`, `enctype`, `enterkeyhint`, `fetchpriority`, `for`, `form`, `formaction`, `formenctype`, `formmethod`, `formnovalidate`, `formtarget`, `headers`, `headingoffset`, `headingreset`, `height`, `hidden`, `high`, `href`, `hreflang`, `http-equiv`, `id`, `imagesizes`, `imagesrcset`, `inert`, `inputmode`, `integrity`, `is`, `ismap`, `itemid`, `itemprop`, `itemref`, `itemscope`, `itemtype`, `kind`, `label`, `lang`, `list`, `loading`, `loop`, `low`, `max`, `maxlength`, `media`, `method`, `min`, `minlength`, `multiple`, `muted`, `name`, `nomodule`, `nonce`, `novalidate`, `open`, `optimum`, `pattern`, `ping`, `placeholder`, `playsinline`, `popover`, `popovertarget`, `popovertargetaction`, `poster`, `preload`, `readonly`, `referrerpolicy`, `rel`, `required`, `reversed`, `rows`, `rowspan`, `sandbox`, `scope`, `selected`, `shadowrootclonable`, `shadowrootcustomelementregistry`, `shadowrootdelegatesfocus`, `shadowrootmode`, `shadowrootserializable`, `shadowrootslotassignment`, `shape`, `size`, `sizes`, `slot`, `span`, `spellcheck`, `src`, `srcdoc`, `srclang`, `srcset`, `start`, `step`, `style`, `switch`, `tabindex`, `target`, `title`, `translate`, `type`, `usemap`, `value`, `width`, `wrap`, `writingsuggestions`.

### 1.3 Atributos globais

O padrão permite estes atributos globais nos elementos HTML, observadas as regras específicas de cada um:

`accesskey`, `autocapitalize`, `autocorrect`, `autofocus`, `contenteditable`, `dir`, `draggable`, `enterkeyhint`, `headingoffset`, `headingreset`, `hidden`, `inert`, `inputmode`, `is`, `itemid`, `itemprop`, `itemref`, `itemscope`, `itemtype`, `lang`, `nonce`, `popover`, `spellcheck`, `style`, `tabindex`, `title`, `translate`, `writingsuggestions`.

Além deles, o ecossistema HTML reconhece:
- `data-*`: família extensível de atributos de dados personalizados.
- `aria-*`: família de atributos de acessibilidade definida pelo WAI-ARIA; seus nomes e valores devem seguir a especificação ARIA.
- `role`: atributo de semântica/acessibilidade definido pelo WAI-ARIA.

Essas famílias são abertas ou evoluem independentemente; não existe uma enumeração finita de todos os nomes que uma aplicação pode criar em `data-*`.

### 1.4 Atributos de eventos HTML

Atributos de manipuladores de eventos listados pelo índice WHATWG:

`onafterprint`, `onauxclick`, `onbeforeinput`, `onbeforematch`, `onbeforeprint`, `onbeforetoggle`, `onbeforeunload`, `onblur`, `oncancel`, `oncanplay`, `oncanplaythrough`, `onchange`, `onclick`, `onclose`, `oncommand`, `oncontextlost`, `oncontextmenu`, `oncontextrestored`, `oncopy`, `oncuechange`, `oncut`, `ondblclick`, `ondrag`, `ondragend`, `ondragenter`, `ondragleave`, `ondragover`, `ondragstart`, `ondrop`, `ondurationchange`, `onemptied`, `onended`, `onerror`, `onfocus`, `onformdata`, `onhashchange`, `oninput`, `oninvalid`, `onkeydown`, `onkeypress`, `onkeyup`, `onlanguagechange`, `onload`, `onloadeddata`, `onloadedmetadata`, `onloadstart`, `onmessage`, `onmessageerror`, `onmousedown`, `onmouseenter`, `onmouseleave`, `onmousemove`, `onmouseout`, `onmouseover`, `onmouseup`, `onoffline`, `ononline`, `onpagehide`, `onpagereveal`, `onpageshow`, `onpageswap`, `onpaste`, `onpause`, `onplay`, `onplaying`, `onpopstate`, `onprogress`, `onratechange`, `onreset`, `onresize`, `onrejectionhandled`, `onscroll`, `onscrollend`, `onsecuritypolicyviolation`, `onseeked`, `onseeking`, `onselect`, `onslotchange`, `onstalled`, `onstorage`, `onsubmit`, `onsuspend`, `ontimeupdate`, `ontoggle`, `onunhandledrejection`, `onunload`, `onvolumechange`, `onwaiting`, `onwheel`.

Atributos de eventos de `Window` aparecem associados a `body` no índice; os demais são definidos para elementos HTML conforme suas tabelas normativas. A existência do atributo não significa que todos os eventos sejam aplicáveis a todos os elementos.

### 1.5 Valores enumerados relevantes

Além dos nomes de tags e atributos, HTML define vocabulários de valores. Exemplos importantes:

- `input[type]`: `hidden`, `text`, `search`, `tel`, `url`, `email`, `password`, `date`, `month`, `week`, `time`, `datetime-local`, `number`, `range`, `color`, `checkbox`, `radio`, `file`, `submit`, `image`, `reset`, `button`.
- `button[type]`: `submit`, `reset`, `button`.
- `form[method]`: `get`, `post`, `dialog`.
- `script[type]`: inclui `module`, `importmap`, `speculationrules` e tipos MIME válidos conforme o padrão.
- `loading`: `lazy`, `eager`.
- `fetchpriority`: `auto`, `high`, `low`.
- `popover`: `auto`, `manual`, `hint`.
- `contenteditable`: `true`, `false`, `plaintext-only`.
- `dir`: `ltr`, `rtl`, `auto`.

Essa seção apresenta valores enumerados relevantes, não todos os tokens possíveis de todos os atributos. Muitos atributos aceitam texto, URLs, números, MIME types, listas de tokens ou valores definidos por outras especificações.

---

## 2. NML — inventário do vocabulário atual

A lista abaixo foi confrontada com a gramática formal, a sintaxe oficial e o lexer/parser presentes no repositório NML na branch `main`, em 28/12/2026.

### 2.1 Palavras reservadas reconhecidas pelo lexer

Estas são as palavras que o lexer atual classifica explicitamente como token do tipo `palavra`:

`nml`, `raiz`, `se`, `senao`, `para`, `em`, `verdadeiro`, `falso`, `nulo`, `e`, `ou`, `nao`, `importar`.

**Total confirmado no lexer: 13 palavras reservadas.**

### 2.2 Palavras contextuais e formas especiais

Estas palavras têm significado definido pela gramática/parser ou pela validação, mas não integram a lista de 13 palavras reservadas do lexer:

- Metadados de raiz: `arquivo`, `arq`, `versao`, `vers`.
- Qualificadores de metadados: `unico`, `multiplo`, `todas`.
- Palavras especiais de dimensão: `automatico`, `minimo`, `maximo`.
- Tipos de conteúdo: `texto`, `inteiro`, `decimal`, `booleano`, `nulo`, `cor`, `dimensao`, `duracao`, `lista`, `objeto`, `expressao`, `referencia`.
- Operadores simbólicos: `=`, `==`, `!=`, `<`, `<=`, `>`, `>=`, `+`, `-`, `*`, `/`, `%`, `!`, `.`, `@`.
- Unidades: `px`, `dp`, `%`, `ms`, `s`.

### 2.3 Elementos/declarações documentados na sintaxe NML

Os nomes abaixo aparecem como tipos de elemento ou declaração nos exemplos e na sintaxe oficial. Eles são identificadores de elemento, não palavras reservadas do lexer; a linguagem permite nomes de elementos definidos pelo ambiente/esquema e componentes.

**Estrutura, documento e configuração**

`raiz`, `janela`, `painel`, `plataforma`, `importar`, `conversao`.

**Conteúdo e layout**

`texto`, `coluna`, `linha`, `botao`, `campo`, `imagem`, `separador`, `formulario`.

**Estado, controle e reatividade**

`estado`, `signal`, `se`, `senao`, `para`.

**Estilos, recursos e composição**

`estilo`, `fonte`, `audio`, `componente`, `parametro`, `instancia`.

**Navegação, adaptação e integração**

`adaptacao`, `tela`, `rota`, `animacao`, `externo`.

Observação: `raiz`, `se`, `senao`, `para` e `importar` também são reservadas/contextuais conforme a seção anterior. Os demais nomes permanecem identificadores usados para declarar elementos.

### 2.4 Propriedades e nomes de configuração documentados

A sintaxe oficial demonstra propriedades declarativas como:

`titulo`, `largura`, `altura`, `visivel`, `habilitado`, `rotulo`, `texto`, `valor`, `inicial`, `estilo`, `configuracao`, `alinhamento`, `distribuicao`, `direcao`, `espacamento`, `margem`, `preenchimento`, `min_largura`, `max_largura`, `min_altura`, `max_altura`, `fundo`, `cor_fundo`, `cor_texto`, `borda_cor`, `borda_espessura`, `raio`, `fonte_tamanho`, `opacidade`, `origem`, `descricao`, `tipo`, `arquivo`, `biblioteca`, `como`, `parametros`, `acessibilidade`, `papel`, `condicao`, `aplicar`, `destino`, `propriedade`, `de`, `para`, `duracao`, `atraso`, `curva`, `sistema`, `componente`, `identificador`, `funcao`, `entrada`, `saida`, `ao_clicar`, `ao_alterar`, `ao_receber_foco`, `ao_perder_foco`.

Essa relação é o vocabulário encontrado na sintaxe e nos exemplos normativos consultados; não é uma lista de palavras reservadas e não deve ser confundida com um catálogo fechado de propriedades permitidas. Propriedades são identificadores, e sua validade depende do esquema/contrato do elemento e do ambiente.

### 2.5 Construções e recursos da linguagem NML

- Documento: declaração cardinal `nml raiz(nome): { ... };`.
- Metadados: `arquivo(...)` e `versao(...)`.
- Elementos: `nome(identificador): { ... };`, com tipo de conteúdo opcional.
- Propriedades: `nome: valor;`.
- Valores: texto, inteiro, decimal, booleano, nulo, cor, dimensão, duração, lista, objeto, expressão, referência e símbolo.
- Referências: caminho iniciado por `@`.
- Controle: `se`, `senao`, `para`.
- Expressões: atribuição, operadores lógicos, comparação, aritmética, acesso a membros e chamadas.
- Comentários: `//` e `/* ... */`.
- Reatividade/eventos documentados: `estado`, `signal`, `ao_clicar`, `ao_alterar`, `ao_receber_foco`, `ao_perder_foco`.
- Componentes: `componente`, `parametro`, `instancia`.
- Recursos e integração: `imagem`, `fonte`, `audio`, `externo`, `plataforma`, `importar`.
- Web: `importar(web)`/biblioteca `nml.web` e declaração explícita `conversao(... destino: "html" ...)`.

---

## 3. Comparação direta

| Área | HTML Living Standard | NML atual |
|---|---|---|
| Raiz do documento | `html`, `head`, `body` | `nml raiz(identificador)` |
| Estrutura semântica | Tags específicas como `article`, `nav`, `section`, `header`, `footer` | Elementos como `janela`, `painel`, `coluna`, `linha`; não há paridade semântica tag a tag documentada |
| Texto | Elementos inline e de bloco especializados | Elemento `texto` e propriedades de conteúdo |
| Mídia | `img`, `picture`, `audio`, `video`, `source`, `track`, etc. | `imagem`, `audio`, `fonte`; vídeo e seleção responsiva de fontes não aparecem como elementos documentados na sintaxe consultada |
| Formulários | `form`, `input`, `select`, `textarea`, `button`, validação e demais controles | `formulario`, `campo`, `botao`; catálogo de tipos e validação HTML não tem equivalência completa documentada |
| Tabelas | `table`, `tr`, `td`, `th`, grupos e atributos | Não há elementos de tabela documentados na sintaxe oficial consultada |
| Acessibilidade | Atributos globais, ARIA, semântica e APIs | Bloco `acessibilidade` com `rotulo`, `descricao`, `papel`; cobertura de atributos e estados ARIA não está enumerada |
| Eventos | Grande conjunto de event handler attributes e APIs DOM | Eventos declarativos documentados: `ao_clicar`, `ao_alterar`, `ao_receber_foco`, `ao_perder_foco` |
| Estado/reatividade | APIs DOM/JavaScript e eventos | `estado`, `signal`, expressões e atualização reativa previstas na linguagem |
| Estilos | Atributo `style`, elemento `style` e CSS | Elemento `estilo` e propriedades visuais próprias; NSL é a linguagem de estilos do ecossistema |
| Componentes | Custom elements, templates, slots e APIs associadas | `componente`, `parametro`, `instancia` |
| Navegação | Links, formulários, APIs de navegação | `tela`, `rota` |
| Animação | CSS/WAAPI e APIs relacionadas | Elemento `animacao` |
| Web | Formato nativo do navegador | Conversão opcional via biblioteca `nml.web`; não faz parte do núcleo nativo |

**Leitura correta da comparação:** a NML não precisa copiar literalmente o vocabulário HTML. A comparação deve verificar se cada capacidade relevante do HTML possui uma construção NML equivalente, uma abstração superior ou uma decisão explícita de não suporte. Nomes diferentes não significam ausência de capacidade; da mesma forma, ter um elemento com nome parecido não prova equivalência funcional.

---

## 4. Critérios para a próxima etapa de comparação

Para cada elemento, atributo, evento ou capacidade HTML, a auditoria futura deverá marcar:

- **Equivalente direto:** NML oferece a mesma capacidade com semântica compatível.
- **Equivalente por abstração:** NML oferece a capacidade por uma construção diferente ou de nível superior.
- **Parcial:** existe suporte, mas faltam atributos, estados, casos de uso ou comportamento.
- **Ausente:** não há construção ou mecanismo correspondente identificado.
- **Fora do escopo:** a capacidade pertence a CSS, JavaScript, SVG, MathML, APIs do navegador ou outra especificação e precisa ser auditada separadamente.
- **Não verificado:** a documentação ou implementação atual não permite confirmar o comportamento.

A auditoria de vocabulário não substitui testes de implementação. Para marcar uma capacidade como equivalente, será necessário verificar parser, validador, runtime e conversor web, quando aplicável.

---

## 5. Fontes e arquivos usados

### HTML

- [WHATWG — HTML Living Standard: Index](https://html.spec.whatwg.org/dev/indices.html) — índice oficial de elementos, atributos, eventos e interfaces. Edição consultada: 21/12/2026.
- [WHATWG — HTML Living Standard](https://html.spec.whatwg.org/multipage/) — especificação normativa.

### NML — repositório

- [Sintaxe-NML.md](Sintaxe-NML.md)
- [Gramatica-Formal-NML.md](Gramatica-Formal-NML.md)
- [Especificacao-Tecnica-NML.md](Especificacao-Tecnica-NML.md)
- [source/main.nbx](source/main.nbx) — lexer, parser e validação atuais.
- [Biblioteca-Padrao-e-Web-NML.md](Biblioteca-Padrao-e-Web-NML.md)
- [source/web.nbx](source/web.nbx) — conversor web atual.

**Regra de manutenção:** quando o HTML Living Standard ou a gramática/implementação NML mudar, atualizar este inventário e registrar a data da revisão. A lista de NML deve refletir o código realmente implementado, não apenas recursos planejados no roadmap.


---

## 6. Equivalências HTML recomendadas para incorporar à NML

Esta seção transforma a comparação anterior em uma lista de evolução da linguagem. Ela reúne capacidades do HTML que fazem sentido como construções nativas da NML, sem obrigar a NML a copiar a sintaxe HTML. Os nomes propostos em português seguem a identidade da linguagem; os nomes HTML aparecem como referência de equivalência.

**Status nesta seção:**
- **Já existe:** a sintaxe NML documenta uma construção correspondente. Isso não garante que todos os backends a implementem integralmente.
- **Expandir:** existe uma construção NML relacionada, mas faltam propriedades, estados ou comportamento.
- **Adicionar:** não foi encontrada uma construção correspondente na sintaxe atual.
- **Módulo opcional:** capacidade que deve ser oferecida por biblioteca ou backend especializado, e não necessariamente pelo núcleo.

### 6.1 Estrutura semântica de documentos

| HTML | Construção NML recomendada | Situação | Finalidade |
|---|---|---|---|
| `html`, `head`, `body` | `nml raiz(...)`, metadados e `janela(...)` | Já existe | Raiz, metadados e superfície principal do documento. Não é necessário reproduzir três tags. |
| `header` | `cabecalho(nome)` | Adicionar | Cabeçalho de página, janela ou seção. |
| `footer` | `rodape(nome)` | Adicionar | Rodapé semântico. |
| `main` | `principal(nome)` | Adicionar | Conteúdo principal único da tela/documento. |
| `nav` | `navegacao(nome)` | Adicionar | Grupo de navegação e seus destinos. |
| `section` | `secao(nome)` | Adicionar | Seção temática. |
| `article` | `artigo(nome)` | Adicionar | Conteúdo independente e reutilizável. |
| `aside` | `lateral(nome)` | Adicionar | Conteúdo complementar ou lateral. |
| `search` | `busca(nome)` | Adicionar | Região semântica de busca. |
| `address` | `contato(nome)` | Adicionar | Informações de contato relacionadas ao conteúdo. |
| `hgroup` | `grupo_titulo(nome)` | Adicionar | Agrupamento de título e subtítulo. |
| `h1`–`h6` | `titulo(nome)` com propriedade `nivel: 1..6` | Adicionar | Hierarquia de títulos sem criar seis elementos diferentes. |
| `div` | `painel`, `coluna`, `linha` | Já existe | Contêiner genérico e composição de layout. |
| `p` | `paragrafo(nome)` | Adicionar | Unidade semântica de parágrafo. |
| `hr` | `separador(nome)` | Já existe | Separação temática. |
| `pre` | `texto_preformatado(nome)` | Adicionar | Preservar espaços, quebras de linha e formatação textual. |
| `blockquote`, `q` | `citacao(nome)` e `citacao_inline(nome)` | Adicionar | Citações em bloco e em linha, com origem opcional. |
| `figure`, `figcaption` | `figura(nome)` e propriedade `legenda` ou elemento `legenda(nome)` | Adicionar | Mídia/ilustração com legenda associada. |
| `ol`, `ul`, `menu`, `li` | `lista(nome)`, `item(nome)` | Adicionar | Listas ordenadas, não ordenadas e menus. Propriedade `ordenacao` define o tipo. |
| `dl`, `dt`, `dd` | `lista_definicoes(nome)`, `termo(nome)`, `definicao(nome)` | Adicionar | Listas de termos e definições. |

### 6.2 Texto e semântica inline

Recomenda-se que a NML tenha elementos semânticos de texto, em vez de depender apenas de um elemento genérico `texto` e de estilos visuais.

| HTML | Construção NML recomendada | Situação | Finalidade |
|---|---|---|---|
| `a` | `link(nome)` com `destino`, `abrir_em` e `relacao` | Adicionar | Navegação e links externos/internos. |
| `span` | `trecho(nome)` | Adicionar | Contêiner inline sem semântica própria. |
| `strong`, `b` | `destaque(nome)` com propriedade semântica `importancia` | Adicionar | Importância semântica versus destaque visual. |
| `em`, `i` | `enfase(nome)` | Adicionar | Ênfase semântica ou voz alternativa. |
| `u`, `mark`, `s`, `small` | `sublinhado`, `marcado`, `obsoleto`, `texto_secundario` | Adicionar | Marcação, anotação, conteúdo não mais válido e texto auxiliar. |
| `abbr`, `dfn` | `abreviacao(nome)`, `termo_definido(nome)` | Adicionar | Abreviações e termos definidos. |
| `code`, `kbd`, `samp`, `var` | `codigo`, `tecla`, `saida_exemplo`, `variavel_textual` | Adicionar | Código, entrada de teclado, saída e variáveis em conteúdo técnico. |
| `sub`, `sup` | `subscrito`, `sobrescrito` | Adicionar | Notação científica e tipográfica. |
| `del`, `ins` | `removido`, `inserido` | Adicionar | Revisões e alterações de conteúdo, com data/autoria opcionais. |
| `time`, `data` | `data_hora(nome)` e propriedade `valor_iso` | Adicionar | Data/hora legível e valor normalizado. |
| `br`, `wbr` | `quebra_linha`, `ponto_quebra` | Adicionar | Quebra explícita e ponto permitido de quebra. |
| `bdi`, `bdo`, `ruby`, `rt`, `rp` | Recursos de direção de texto e anotação fonética | Módulo opcional | Internacionalização, escrita bidirecional e anotação ruby. |
| `cite`, `data`, `code` | Elementos semânticos próprios | Expandir | Metadados de citação, valor legível por máquina e trechos de código. |

**Regra recomendada:** semântica e apresentação devem ser separadas. Por exemplo, `forte` indica importância; a aparência em negrito pode ser definida pelo tema/NSL. Da mesma forma, `titulo(nivel: 1)` representa hierarquia, não apenas tamanho da fonte.

### 6.3 Imagens, áudio, vídeo e conteúdo incorporado

| HTML | Construção NML recomendada | Situação | Finalidade |
|---|---|---|---|
| `img` | `imagem(nome)` com `origem`, `descricao`, `largura`, `altura` | Já existe / Expandir | Imagem com texto alternativo, dimensões e política de carregamento. |
| `picture`, `source`, `srcset` | `imagem_adaptavel(nome)` com fontes por condição/resolução | Adicionar | Seleção de imagem por densidade, formato e viewport. |
| `audio` | `audio(nome)` com `controles`, `reproduzir`, `volume`, `repetir` | Expandir | Reprodução e controle de áudio. |
| `video` | `video(nome)` | Adicionar | Reprodução de vídeo, poster, controles, legenda e faixas de áudio. |
| `track` | `faixa(nome)` dentro de mídia | Adicionar | Legendas, descrições e metadados temporizados. |
| `canvas` | `superficie_grafica(nome)` | Módulo opcional | Desenho 2D/3D por API gráfica, sem obrigar o núcleo a adotar Canvas. |
| `map`, `area` | `mapa_interativo(nome)`, `regiao_clicavel(nome)` | Adicionar | Regiões acionáveis sobre uma imagem. |
| `iframe`, `embed`, `object` | `conteudo_incorporado(nome)` com política explícita | Módulo opcional | Conteúdo externo isolado, com permissões e origem controladas. |
| `svg` | Biblioteca `nml.svg` ou elemento `grafico_vetorial` | Módulo opcional | Gráficos vetoriais e ícones escaláveis. |
| `math` | Biblioteca `nml.mathml` ou elemento `expressao_matematica` | Módulo opcional | Fórmulas e notação matemática estruturada. |

Para recursos externos, a NML deve manter a política de caminhos e permissões já definida para `imagem`, `fonte` e `audio`. Conteúdo incorporado não deve executar código arbitrário nem conceder acesso irrestrito ao sistema.

### 6.4 Formulários e controles

A NML já documenta `formulario`, `campo` e `botao`. A recomendação é expandir esses elementos com tipos, validação, estados e semântica compatíveis com os controles HTML.

| HTML | Construção NML recomendada | Situação | Finalidade |
|---|---|---|---|
| `form` | `formulario(nome)` | Já existe / Expandir | Submissão, método, destino, estado e validação do formulário. |
| `input` | `campo(nome)` com `tipo` enumerado | Expandir | Texto, senha, email, telefone, número, data, hora, intervalo, cor, arquivo, checkbox, radio e botões. |
| `textarea` | `area_texto(nome)` | Adicionar | Texto multilinha, limite e redimensionamento. |
| `select`, `option`, `optgroup` | `seletor(nome)`, `opcao(nome)`, `grupo_opcoes(nome)` | Adicionar | Seleção simples ou múltipla, com agrupamento. |
| `datalist` | `sugestoes(nome)` | Adicionar | Sugestões associadas a um campo. |
| `label` | Propriedade `rotulo` em controles e elemento `rotulo(nome)` | Expandir | Rótulo associado e clicável. |
| `fieldset`, `legend` | `grupo_campos(nome)`, `legenda(nome)` | Adicionar | Agrupar controles relacionados. |
| `output` | `saida_formulario(nome)` | Adicionar | Resultado calculado ou resposta de formulário. |
| `progress` | `progresso(nome)` | Adicionar | Progresso de uma tarefa. |
| `meter` | `medidor(nome)` | Adicionar | Valor em uma faixa conhecida, como nível ou capacidade. |
| `button` | `botao(nome)` com `tipo` | Já existe / Expandir | Ação, submissão e redefinição. |

**Tipos recomendados para `campo.tipo`:** `texto`, `busca`, `email`, `telefone`, `url`, `senha`, `numero`, `intervalo`, `data`, `mes`, `semana`, `hora`, `data_hora`, `cor`, `checkbox`, `radio`, `arquivo`. O conjunto deve ser validado pelo tipo de backend e não apenas aceito como string livre.

**Propriedades recomendadas para controles:** `rotulo`, `descricao`, `placeholder`, `valor`, `valor_inicial`, `minimo`, `maximo`, `passo`, `comprimento_minimo`, `comprimento_maximo`, `padrao`, `obrigatorio`, `somente_leitura`, `habilitado`, `selecionado`, `multiplo`, `autocompletar`, `mensagem_erro`, `validade` e `nome`.

### 6.5 Tabelas e dados tabulares

Não há uma construção de tabela documentada na NML atual. Recomenda-se adicionar:

| HTML | Construção NML recomendada | Situação | Finalidade |
|---|---|---|---|
| `table` | `tabela(nome)` | Adicionar | Estrutura de dados em linhas e colunas. |
| `caption` | `legenda_tabela(nome)` ou propriedade `legenda` | Adicionar | Título/descrição da tabela. |
| `thead`, `tbody`, `tfoot` | `cabecalho_tabela`, `corpo_tabela`, `rodape_tabela` | Adicionar | Separação semântica de grupos de linhas. |
| `tr` | `linha_tabela(nome)` | Adicionar | Linha. |
| `th` | `celula_cabecalho(nome)` | Adicionar | Célula de cabeçalho com escopo. |
| `td` | `celula(nome)` | Adicionar | Célula de dados. |
| `colgroup`, `col` | `grupo_colunas`, `coluna_tabela` | Adicionar | Configuração de colunas e larguras. |

Propriedades necessárias: `colspan`, `rowspan`, `escopo`, `cabecalhos`, `largura`, `alinhamento`, `ordenavel` e `legenda`. A tabela deve oferecer navegação acessível por teclado e leitura correta por tecnologias assistivas.

### 6.6 Interação, diálogos e componentes

| HTML | Construção NML recomendada | Situação | Finalidade |
|---|---|---|---|
| `details`, `summary` | `expansivel(nome)`, `resumo(nome)` | Adicionar | Conteúdo recolhível/expansível. |
| `dialog` | `dialogo(nome)` | Adicionar | Janela modal ou não modal, com abertura, fechamento e foco controlado. |
| `template` | `modelo(nome)` | Expandir | Definição reutilizável que não é instanciada automaticamente. |
| `slot` | `encaixe(nome)` ou slots nomeados em componentes | Expandir | Pontos de composição de conteúdo em componentes. |
| Custom elements | `componente(nome)`, `parametro`, `instancia` | Já existe / Expandir | Componentes reutilizáveis e extensíveis. |
| `popover` | Propriedade `popover` ou elemento `sobreposicao(nome)` | Adicionar | Conteúdo contextual não modal. |
| `command`, `commandfor` | `acao(nome)` e `alvo` | Adicionar | Ações declarativas vinculadas a controles. |

Diálogos e popovers devem definir regras de foco, teclado, fechamento, hierarquia de sobreposição e acessibilidade. Não basta renderizar uma caixa visual.

### 6.7 Atributos HTML que devem virar propriedades NML

A NML não precisa reproduzir atributos HTML literalmente. Recomenda-se adotar equivalentes idiomáticos e consistentes, aplicáveis apenas aos elementos compatíveis.

| Grupo HTML | Propriedades NML recomendadas |
|---|---|
| Identidade e semântica: `id`, `class`, `role`, `title`, `lang`, `dir` | `identificador`, `classes`, `papel`, `titulo`, `idioma`, `direcao_texto` |
| Visibilidade e interação: `hidden`, `inert`, `tabindex`, `autofocus`, `contenteditable` | `visivel`, `interativo`, `ordem_foco`, `foco_inicial`, `editavel` |
| Dimensões: `width`, `height`, `min`, `max`, `size` | Reutilizar `largura`, `altura`, `min_largura`, `max_largura`, `min_altura`, `max_altura`; adicionar limites de valor quando aplicável. |
| Recursos: `src`, `srcset`, `alt`, `poster`, `preload`, `loading`, `decoding` | `origem`, `fontes`, `descricao`, `poster`, `precarregamento`, `carregamento`, `decodificacao` |
| Links: `href`, `target`, `rel`, `download`, `hreflang` | `destino`, `abrir_em`, `relacao`, `baixar`, `idioma_destino` |
| Formulários: `type`, `name`, `value`, `placeholder`, `required`, `disabled`, `readonly`, `checked`, `selected`, `multiple` | `tipo`, `nome`, `valor`, `placeholder`, `obrigatorio`, `habilitado`, `somente_leitura`, `marcado`, `selecionado`, `multiplo` |
| Validação: `min`, `max`, `step`, `minlength`, `maxlength`, `pattern`, `autocomplete` | `minimo`, `maximo`, `passo`, `comprimento_minimo`, `comprimento_maximo`, `padrao`, `autocompletar` |
| Tabelas: `colspan`, `rowspan`, `scope`, `headers` | `colunas_mescladas`, `linhas_mescladas`, `escopo`, `cabecalhos` |
| Mídia: `controls`, `autoplay`, `loop`, `muted`, `playsinline`, `kind`, `srclang` | `controles`, `reproduzir_automaticamente`, `repetir`, `mudo`, `reproducao_em_linha`, `tipo_faixa`, `idioma` |
| Segurança e integração: `sandbox`, `allow`, `referrerpolicy`, `integrity`, `crossorigin` | `isolamento`, `permissoes`, `politica_referencia`, `integridade`, `origem_cruzada` |
| Dados e acessibilidade: `data-*`, `aria-*` | `dados` como mapa tipado e bloco `acessibilidade` com nomes/estados ARIA padronizados. |

As propriedades `identificador`, `classes`, `papel`, `idioma` e `direcao_texto` devem ter regras globais bem definidas. Já propriedades como `src`, `poster`, `minimo` e `maximo` são específicas de determinados tipos de elemento.

### 6.8 Eventos HTML e eventos declarativos NML

A NML já documenta `ao_clicar`, `ao_alterar`, `ao_receber_foco` e `ao_perder_foco`. Recomenda-se padronizar uma família de eventos `ao_*` com parâmetros tipados e disponibilidade por contrato do elemento.

**Eventos prioritários para adicionar:**

| Eventos HTML equivalentes | Evento NML recomendado |
|---|---|
| `oninput`, `onchange` | `ao_digitar`, `ao_alterar` |
| `onsubmit`, `onreset`, `onformdata` | `ao_enviar`, `ao_redefinir`, `ao_preparar_dados` |
| `onkeydown`, `onkeyup`, `onkeypress` | `ao_pressionar_tecla`, `ao_soltar_tecla` |
| `onfocus`, `onblur` | `ao_receber_foco`, `ao_perder_foco` |
| `onclick`, `ondblclick`, `onauxclick` | `ao_clicar`, `ao_clicar_duplo`, `ao_clicar_secundario` |
| `onpointerdown`, `onpointerup`, `onpointermove`, `onpointercancel` | `ao_toque_iniciar`, `ao_toque_finalizar`, `ao_arrastar`, `ao_cancelar_toque` |
| `onmouseenter`, `onmouseleave`, `onmouseover`, `onmouseout` | `ao_entrar`, `ao_sair`, `ao_passar_cursor` |
| `ondragstart`, `ondragover`, `ondrop`, `ondragend` | `ao_iniciar_arraste`, `ao_arrastar_sobre`, `ao_soltar`, `ao_finalizar_arraste` |
| `onscroll`, `onscrollend`, `onresize` | `ao_rolar`, `ao_terminar_rolagem`, `ao_redimensionar` |
| `onload`, `onerror`, `onabort` | `ao_carregar`, `ao_falhar`, `ao_cancelar` |
| `onplay`, `onpause`, `onended`, `ontimeupdate`, `onvolumechange` | `ao_reproduzir`, `ao_pausar`, `ao_terminar`, `ao_atualizar_tempo`, `ao_alterar_volume` |
| `ontoggle`, `oncancel`, `onclose`, `onbeforetoggle` | `ao_alternar`, `ao_cancelar`, `ao_fechar`, `antes_de_alternar` |
| `oncopy`, `oncut`, `onpaste` | `ao_copiar`, `ao_recortar`, `ao_colar` |

A família Pointer/Touch deve ser independente do dispositivo de entrada, oferecendo um modelo unificado para mouse, toque e caneta. Eventos de teclado devem expor uma estrutura de evento tipada, não apenas uma string. Eventos globais de janela/rede, como `online`, `offline`, `message` e mudanças de histórico, devem pertencer a serviços/eventos de aplicação, não a qualquer elemento visual.

### 6.9 Acessibilidade e internacionalização

Expandir o bloco `acessibilidade` existente para suportar, conforme a especificação WAI-ARIA:

- `rotulo` e `rotulo_referenciado` (equivalentes a `aria-label` e `aria-labelledby`);
- `descricao` e `descricao_referenciada` (equivalentes a `aria-description` e `aria-describedby`);
- `papel` (equivalente a `role`);
- estados `expandido`, `recolhido`, `marcado`, `selecionado`, `desabilitado`, `ocupado`, `oculto` e `modal`;
- relações `controle`, `proprietario`, `nivel`, `posicao` e `total`, quando aplicáveis;
- navegação por teclado, ordem de foco, foco visível e anúncios de atualização dinâmica.

Adicionar propriedades globais `idioma`, `direcao_texto`, `texto_alternativo` e `ordem_foco`. Os valores e relações devem ser validados e mapeados para o backend nativo e, quando houver conversão web, para atributos HTML/ARIA equivalentes.

### 6.10 Metadados e recursos próprios da Web

As capacidades abaixo devem ficar na biblioteca `nml.web` ou em módulos especializados, pois não são requisitos do núcleo nativo:

- Metadados de página equivalentes a `title`, `meta`, `link`, `base` e `manifest`.
- SEO: título, descrição, idioma, URL canônica, Open Graph e dados estruturados.
- Carregamento de scripts e módulos, mapas de importação e políticas de segurança de conteúdo, sempre com origem/permissão explícitas.
- Integração com APIs do navegador, armazenamento web, notificações, compartilhamento, histórico e service workers.
- Exportação de recursos responsivos, favicon, ícones e manifest de aplicação web.

Não transformar `script`, `style`, `head` ou `body` em palavras reservadas NML. O conversor deve gerar a estrutura HTML necessária a partir das declarações de alto nível.

### 6.11 Ordem recomendada de implementação

1. **Semântica e navegação:** `cabecalho`, `rodape`, `principal`, `secao`, `artigo`, `navegacao`, `link`, títulos hierárquicos e parágrafos.
2. **Texto e conteúdo:** listas, citações, código, abreviações, figuras e legendas.
3. **Formulários completos:** tipos de campo, seleção, área de texto, validação, grupos, progresso e medidores.
4. **Acessibilidade:** propriedades globais, estados/relacionamentos ARIA e navegação por teclado.
5. **Dados tabulares:** tabelas acessíveis com cabeçalho, corpo, rodapé e células.
6. **Mídia:** vídeo, faixas/legendas, imagens responsivas e controles de áudio.
7. **Interação:** diálogos, conteúdo expansível, popovers e modelo unificado de eventos.
8. **Módulos Web:** metadados, SEO, SVG, MathML e APIs específicas de navegador.

**Critério de conclusão:** cada item só deve sair de “Adicionar/Expandir” quando tiver gramática/sintaxe documentada, validação semântica, comportamento no runtime nativo e, quando aplicável, conversão web testada. A simples aceitação do nome pelo parser ou sua presença no realce de sintaxe não constitui implementação.

