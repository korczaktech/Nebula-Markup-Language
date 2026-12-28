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
