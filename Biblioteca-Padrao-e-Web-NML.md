# Biblioteca padrão e ecossistema NML

**Versão da biblioteca:** 1.0.0  \n**Status:** Fase 3 concluída e validada na CI  
**Implementação:** Nebula  
**Módulo web:** opcional e explicitamente chamado

## 1. Arquitetura

O núcleo NML continua independente de HTML, DOM e CSS. O fluxo web existe somente no módulo opcional `web`, depois que a aplicação importa `nml.web` no documento e chama a API de conversão.

Fluxo:

```text
Fonte NML
  -> análise léxica, sintática e semântica
  -> AST validada
  -> importação explícita de nml.web
  -> chamada explícita do conversor
  -> HTML5 + CSS
  -> index.html + nml.css
```

A conversão não é executada pelo parser, pelo runtime nativo ou pelo renderer. Não há fallback automático para navegador.

## 2. Módulos oficiais

| Módulo NML | Implementação Nebula | Responsabilidade |
|---|---|---|
| `nml.core` | `biblioteca_padrao.nbx` | Catálogo e registro dos módulos oficiais |
| `nml.texto` | `stdlib_texto.nbx` | Operações de texto e escaping HTML |
| `nml.cores` | `stdlib_cores.nbx` | Validação e normalização de cores hexadecimais |
| `nml.recursos` | `stdlib_recursos.nbx` | Resolução confinada de recursos locais |
| `nml.web` | `web.nbx` | Conversão estática NML para HTML5/CSS |

A aplicação Nebula registra o catálogo com `nml_stdlib_registrar()`. O registro disponibiliza os nomes oficiais ao validador sem transformar HTML em dependência do núcleo.

## 3. APIs da biblioteca padrão

### Catálogo

- `nml_stdlib_versao()`: versão semântica da biblioteca.
- `nml_stdlib_modulos()`: lista ordenada dos módulos oficiais.
- `nml_stdlib_modulo_suportado(nome)`: verifica se um módulo pertence ao catálogo.
- `nml_stdlib_modulo_descrever(nome)`: retorna nome, versão e descrição.
- `nml_stdlib_registrar()`: registra os módulos oficiais no ambiente sem limpar registros existentes.

### Texto

- `nml_texto_tamanho(valor)`: quantidade de bytes do texto UTF-8.
- `nml_texto_comeca_com(valor, prefixo)`
- `nml_texto_contem(valor, parte)`
- `nml_texto_substituir(valor, origem, destino)`
- `nml_texto_escapar_html(valor)`

O escaping substitui &, <, >, aspas duplas e aspas simples antes de inserir texto em conteúdo ou atributos HTML.

### Cores

- `nml_cores_validar(valor)`: aceita #RGB, #RRGGBB e #RRGGBBAA.
- `nml_cores_normalizar(valor)`: expande #RGB para oito dígitos e acrescenta alpha FF a #RRGGBB.

### Recursos

- `nml_recurso_resolver(raiz, relativo)`: normaliza o caminho, rejeita caminhos absolutos e traversal para fora da raiz, e verifica a existência do arquivo.
- Diagnósticos: `NML-RES-001` (caminho vazio/absoluto), `NML-RES-002` (fora da raiz) e `NML-RES-003` (ausente).

## 4. Conversão web explícita

O documento que será convertido deve conter as duas declarações:

```nml
importar(web): {
    biblioteca: "nml.web";
};

conversao(site): {
    origem: "site.nml";
    destino: "html";
    saida: "build/web";
};
```

A aplicação também precisa importar o módulo Nebula `web` e chamar `nml_web_converter_fonte(fonte)` ou `nml_web_gerar_artefatos(fonte, diretorio_saida)`.

Exemplo de aplicação Nebula:

```nbx
importar web(NmlWebFilesResult);
importar web(nml_web_gerar_artefatos);
importar sistema(ler_arquivo);

publico funcao principal() -> i64: {
    var fonte: texto = ler_arquivo("site.nml");
    var resultado: NmlWebFilesResult = nml_web_gerar_artefatos(
        fonte, "build/site"
    );
    se (nao resultado.ok): {
        retornar 1;
    };
    retornar 0;
};
```

- `nml_web_converter_fonte`: retorna HTML, CSS e diagnósticos em memória.
- `nml_web_gerar_artefatos`: grava `index.html` e `nml.css` no diretório fornecido. O diretório precisa existir.

A saída é determinística: mesma fonte e mesma versão do conversor produzem os mesmos bytes de HTML e CSS.

## 5. Mapeamento visual

| Elemento NML | HTML5 |
|---|---|
| `janela` | `main` |
| `painel` | `section` |
| `cartao` | `article` |
| `coluna`, `linha` | `div` |
| `formulario` | `form` |
| `texto` | `span` |
| `botao` | `button` |
| `campo` | `input` |
| `imagem` | `img` |
| `separador` | `hr` |

A ordem dos filhos é preservada. Identificadores geram IDs HTML com prefixo `nml-`. Classes CSS são geradas em ordem determinística.

Propriedades de layout e apresentação mapeadas incluem dimensões, limites, margens, preenchimento, espaçamento, cores, raio, opacidade, fonte, direção, alinhamento e distribuição. A unidade lógica dp é convertida para px no destino web.

## 6. Limites da conversão estática

A conversão estática não executa expressões Nebula/NML, Signals, handlers, condicionais, repetição, animações, rotas ou integrações externas. Esses recursos exigem runtime e recebem `WEB-005` quando não podem ser representados estaticamente.

Imagens devem usar caminhos relativos locais. Caminhos absolutos e esquemas externos como javascript:, data:, http: e https: são recusados nesta versão. O módulo não baixa recursos e não executa scripts.

A conversão não promete equivalência comportamental entre uma aplicação nativa interativa e uma página estática. Ela preserva a estrutura e o conjunto de propriedades que possuem mapeamento definido.

## 7. GitHub Pages

Para publicar, gere os artefatos em um diretório já existente e publique esse diretório como raiz do GitHub Pages. O artefato de entrada é `index.html`; a folha `nml.css` é referenciada por caminho relativo. Recursos locais usados por imagens devem ser copiados para dentro da mesma raiz publicada.

Não é necessário instalar Node.js, framework web, bundler ou dependência externa para servir os artefatos.

O repositório inclui o workflow manual `.github/workflows/pages.yml`. Para usá-lo, configure GitHub Pages em **Settings → Pages → Build and deployment → Source: GitHub Actions** e execute **NML - Build de site estático (GitHub Pages)** na aba Actions. O workflow compila o gerador em Nebula, gera os dois arquivos, valida o conteúdo e publica o diretório `build/site`.

## 8. Diagnósticos web

- `WEB-001`: falta importação explícita de `nml.web`.
- `WEB-002`: falta declaração/chamada de conversão para HTML.
- `WEB-005`: recurso dinâmico ou sem equivalência estática.
- `WEB-006`: falha ao gravar os artefatos estáticos.

## 9. Exemplo

O exemplo executável está em `examples/site_web.nml`. A suíte automatizada da Fase 3 está em `source/fase3_testes.nbx` e cobre registro da biblioteca, exigência de importação e chamada explícitas, geração HTML5/CSS, escaping, mapeamento de layout, determinismo e rejeição de conteúdo dinâmico.
