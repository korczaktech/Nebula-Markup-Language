# Distribuição independente NML + NSL

## Objetivo

A distribuição Linux x86_64 entrega os executáveis nativos nml e nsl no mesmo pacote. O usuário final não precisa instalar Nebula para executar os compiladores.

Nebula permanece como linguagem de implementação e ferramenta de bootstrap: os fontes .nbx são compilados para C durante o processo de release e o código C gerado é ligado em executáveis nativos. O executável final não chama nebula run nem carrega o runtime do compilador Nebula.

## Conteúdo do pacote

O workflow .github/workflows/release.yml constrói os dois executáveis e publica nml-linux-x86_64.tar.gz. O pacote contém:
- nml/bin/nml: CLI nativa NML;
- nml/bin/nsl: CLI nativa NSL;
- nml/tools/build-app.sh: coordenador de build NML + NSL;
- nml/tools/merge-style-ir.py: mesclador validado de Style-IR v2.

## Instalação

    curl -fsSL https://raw.githubusercontent.com/korczaktech/Nebula-Markup-Language/main/install.sh | bash

## Comandos

    nml check interface.nml
    nml elements interface.nml
    nml resources interface.nml
    nml style-check interface.nml interface.nslir
    nml render interface.nml interface.nslir 1280 800 > preview.ppm
    nml preview interface.nml interface.nslir 1280 800 preview.ppm
    nml nsl check tema.nsl
    nml nsl compile tema.nsl cartao 42 botao - - 800 600 paisagem 1000
    nml build projeto.nsl cartao dist/interface.nmlapp - 1280 800 paisagem 1000
    nml update
    nml uninstall

O builder lê o manifesto programa-base, descobre o arquivo NML, todos os visuais declarados e os módulos NSL importados. Em seguida, coleta os IDs determinísticos dos elementos NML, compila os estilos por elemento com NSL, mescla as tabelas Style-IR v2, valida a IR resultante com NML e produz um arquivo .nmlapp. O bundle inclui o documento NML e todos os documentos importados, os recursos declarados com seus caminhos relativos, o arquivo NSL principal e todos os módulos NSL importados, a IR, o manifesto e uma prévia PPM gerada pelo rasterizador CPU.

## Limites funcionais

O .nmlapp atual é um bundle de build validado, não um executável interativo universal. O comando `nml render` produz uma imagem estática PPM. `nml preview` grava esse PPM e tenta abri-lo pelo visualizador padrão do Linux (`xdg-open`); não inicia um event loop de aplicação. Para ZenithOS, a API nml_zenithos_renderizar_arquivo consome NML + Style-IR e apresenta no framebuffer quando chamada pelo processo hospedeiro do sistema.

O runtime NML já possui Signals, eventos, handlers e rasterização CPU. O módulo `nml_integrated_runtime` coordena a atualização reativa, a Style-IR v2 e a renderização por frame; a demonstração `source/integrated_demo.nbx` valida a interação entre Nebula, NML e NSL. Ainda é necessário ligar a captura de entrada e a apresentação contínua ao event loop de cada host. O renderer GPU e a janela Linux nativa também permanecem fora do escopo da distribuição atual.

## Portabilidade

A primeira distribuição automatizada é Linux x86_64. O adaptador ZenithOS é uma API de integração freestanding e não está incluído no binário Linux. ARM64 e outros sistemas operacionais exigem workflows e artefatos próprios.

Preview estático no Linux: `nml preview app.nml app.nslir 1280 800 preview.ppm` gera o PPM e abre o visualizador padrão quando `xdg-open` está disponível.
