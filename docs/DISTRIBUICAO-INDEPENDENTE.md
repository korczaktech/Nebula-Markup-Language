# Distribuição independente NML + NSL

## Objetivo

A distribuição Linux x86_64 entrega os executáveis nativos `nml` e `nsl` no mesmo pacote. O usuário final não precisa instalar Nebula para executar esses compiladores.

Nebula permanece como linguagem de implementação e ferramenta de bootstrap: os fontes `.nbx` são compilados para C durante o processo de release e o código C gerado é ligado em executáveis nativos. O executável final não chama `nebula run` nem carrega o runtime do compilador Nebula.

## Build e instalação

O workflow `.github/workflows/release.yml` constrói os dois executáveis e publica `nml-linux-x86_64.tar.gz`. O pacote contém:

- `nml/bin/nml`: CLI nativa NML;
- `nml/bin/nsl`: CLI nativa NSL incluída na distribuição NML.

Instalação:

```sh
curl -fsSL https://raw.githubusercontent.com/korczaktech/Nebula-Markup-Language/main/install.sh | bash
```

Comandos de distribuição:

```sh
nml check interface.nml
nml elements interface.nml
nml style-check interface.nml interface.nslir
nml nsl check tema.nsl
nml nsl compile tema.nsl cartao 42 botao - - 800 600 paisagem 1000
nml update
nml uninstall
```

## Limite funcional da versão atual

A distribuição nativa remove a dependência de Nebula em tempo de execução para as CLIs. Isso não equivale ainda a um empacotador universal de aplicações finais: a CLI NML atualmente oferece validação, enumeração de elementos e validação de compatibilidade de Style-IR. O runtime, layout e renderer existem como APIs Nebula e os adaptadores de apresentação dependem do ambiente gráfico que os hospeda.

O contrato de dados NML-IR + Style-IR já permite validar e consumir estilos. O próximo trabalho de produto é um comando de build de aplicação que compile documentos, associe as regras NSL aos IDs NML, prepare o runtime/renderer e gere um artefato executável para cada plataforma suportada.

## Portabilidade

A primeira distribuição automatizada é Linux x86_64. ZenithOS exige um target freestanding e adaptador gráfico próprio; não é coberto pelo binário Linux e não deve ser tratado como concluído por este pacote.
