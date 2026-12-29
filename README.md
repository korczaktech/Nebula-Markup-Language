# Nebula Markup Language (NML)

NML é uma linguagem de marcação da Korczak Technologies para descrever interfaces e estruturas declarativas, com prioridade para interfaces nativas e ZenithOS.

**NML e Nebula são linguagens diferentes.** Nebula é a linguagem de programação mantida no repositório korczaktech/Nebula. NML é a linguagem de marcação deste repositório. A implementação de NML é escrita em Nebula, mas suas gramáticas e responsabilidades permanecem separadas.

## Princípios

- Implementação de NML integralmente em Nebula.
- Núcleo prioriza interfaces nativas.
- Layout determinístico.
- Reatividade baseada em Signals.
- HTML não é dependência do núcleo.
- Conversão para HTML5/CSS somente por importação e chamada explícitas da biblioteca web.

## Documentação

| Documento | Conteúdo |
|---|---|
| [Sintaxe NML](Sintaxe-NML.md) | Referência principal da sintaxe |
| [Gramática formal](Gramatica-Formal-NML.md) | Tokens, EBNF e desambiguação |
| [Especificação técnica](Especificacao-Tecnica-NML.md) | Semântica, tipos, escopos, reatividade e layout |
| [Arquitetura técnica](Arquitetura-Tecnica-NML.md) | Camadas e estratégia de implementação |
| [Diagnósticos e validação](Diagnosticos-e-Validacao-NML.md) | Códigos de erro e recuperação |
| [Plano de testes](Plano-de-Testes-NML.md) | Casos e critérios por fase |
| [Reatividade e eventos](Reatividade-e-Eventos-NML.md) | Signals, dependências, ciclo de atualização e handlers |
| [Renderização nativa e ZenithOS](Renderizacao-Nativa-e-ZenithOS-NML.md) | Rasterização, recursos, entrada e ABI de framebuffer |
| [Roadmap oficial](Roadmap-Oficial-NML.md) | Distribuição e critérios das três fases |
| [Biblioteca padrão e web](Biblioteca-Padrao-e-Web-NML.md) | APIs oficiais e conversão estática opcional |
| [Integração do ecossistema](docs/INTEGRACAO-ECOSSISTEMA.md) | Contrato de participação da NML no build Nebula + NML + NSL |
| [Distribuição independente](docs/DISTRIBUICAO-INDEPENDENTE.md) | Pacote nativo NML + NSL e limites atuais |
| [Changelog](CHANGELOG.md) | Histórico da versão inicial 1.0.0 |
| [Versão](VERSION) | Versão da biblioteca padrão |

## Implementação

O entrypoint da CLI está em `source/main.nbx`. O núcleo da NML foi separado em módulos Nebula por responsabilidade:

| Módulo | Responsabilidade |
|---|---|
| `ast.nbx` | Nós, resultados, diagnósticos e utilitários da AST |
| `lexer.nbx` | Análise léxica e tokens |
| `parser.nbx` | Parser e resultados sintáticos |
| `validator.nbx` | Validação semântica, esquemas e registros |
| `modules.nbx` | Imports, resolução de arquivos e módulos |
| `ir.nbx` | Compilação, validação e consultas da NML-IR |
| `runtime.nbx` | Instâncias e ciclo de vida declarativo |
| `reactive.nbx` | Signals, dependências, eventos e handlers |
| `layout.nbx` | Árvore visual, medição e layout |
| `graphics.nbx` | Superfícies, rasterização, recursos, hit testing e apresentação |
| `styles.nbx` | Integração e aplicação da Style-IR |
| `cli.nbx` | Comandos de validação, inspeção e renderização |
| `zenith.nbx` | Integração gráfica específica com ZenithOS |

Os adaptadores de plataforma ficam separados: `source/sistema.nbx`, `source/runtime_texto.nbx` e `source/zenith_graphics.nbx`. A biblioteca padrão e o conversor web também permanecem em módulos próprios.

A pasta `source/` contém somente implementação. Exemplos executáveis ficam em `examples/`; testes automatizados, fixtures e scripts de validação ficam em `testes/`. A suíte principal do núcleo está em `testes/nml_core_testes.nbx`.

A implementação fornece lexer, parser, AST, validação semântica, resolução de módulos, IR, runtime declarativo, Signals, layout, rasterização por software, recursos gráficos, hit testing e integração com o framebuffer do ZenithOS. As capacidades e limitações específicas de cada subsistema estão descritas nos documentos técnicos.

## Renderização e níveis de hardware

O armazenamento interno de pixels ARGB32 usa `u32`, reduzindo pela metade o espaço bruto em relação a um pixel armazenado em `u64`. A fronteira atual de apresentação do ZenithOS ainda usa valores de 64 bits; a conversão ocorre somente nessa fronteira, por compatibilidade com a ABI existente.

A API de seleção prevê quatro modos:

- `cpu`: rasterizador por software, disponível como base e fallback.
- `gpu_integrada`: GPU integrada usando backend Vulkan.
- `gpu_dedicada`: GPU dedicada usando backend Vulkan.
- `auto`: prioridade para GPU dedicada, depois integrada e, por último, CPU.

A política de seleção e fallback já está definida no runtime. **Neste estágio, somente o renderer CPU está operacional**: a descoberta de dispositivos Vulkan e os adaptadores de renderização GPU ainda precisam ser integrados. Solicitar um nível GPU sem fallback deve retornar diagnóstico; com fallback, a aplicação pode continuar em CPU.

Vulkan é uma API gráfica, não uma placa de vídeo. Quando o backend estiver integrado, poderá usar uma GPU integrada compatível; uma placa dedicada não será requisito. Em hardware sem suporte Vulkan, a NML continuará funcionando pelo renderer CPU.

## Instalação independente

A release Linux x86_64 empacota os executáveis nativos `nml` e `nsl` juntos. Nebula é usado no processo de build dos compiladores, mas não é necessário para executar as CLIs instaladas.

```sh
curl -fsSL https://raw.githubusercontent.com/korczaktech/Nebula-Markup-Language/main/install.sh | bash
nml check interface.nml
nml nsl check tema.nsl
nml update
```

O pacote de release é publicado pelo workflow `.github/workflows/release.yml` quando uma tag `v*` é criada. A distribuição atual é Linux x86_64; veja [Distribuição independente](docs/DISTRIBUICAO-INDEPENDENTE.md) para os limites da CLI e do runtime de renderização.

## CLI de integração

O entrypoint `source/main.nbx` também fornece os comandos de validação e exportação de IDs usados pelo build composto:

```sh
bash tools/build-cli.sh
build/nml check arquivo.nml
build/nml elements arquivo.nml
build/nml resources arquivo.nml
build/nml style-check arquivo.nml build/estilos.nslir
build/nml render arquivo.nml build/estilos.nslir 1280 800 > preview.ppm
```

O script compila o entrypoint Nebula para C11 e gera um executável nativo. Isso evita depender do interpretador para percorrer árvores NML durante o processo de build.

### Build integrado NML + NSL

Com os binários nativos instalados, o comando composto gera uma Style-IR v2 para cada elemento, mescla os registros, valida os IDs na NML e cria um pacote .nmlapp com fontes NML/NSL e módulos importados, manifesto e preview PPM:

```sh
nml build projeto.nsl cartao build/app.nmlapp - 1280 800 paisagem 1000
nml preview build/app.nml build/app.nslir 1280 800 build/preview.ppm
```

O preview CPU também pode ser gerado diretamente com nml render. O formato PPM P3 é emitido em stdout e pode ser convertido ou aberto por ferramentas de imagem. O .nmlapp é um bundle validado, não um executável interativo universal.

Para o ZenithOS, a API nml_zenithos_renderizar_arquivo carrega um documento NML e uma Style-IR e apresenta o frame no framebuffer do sistema. O event loop e o ciclo de vida interativo continuam sob responsabilidade do host.

## Demonstração nativa

- [Aplicação Nebula que executa a NML no ZenithOS](examples/zenith_demo.nbx)
- [Documento de interface da demonstração](examples/zenith_demo.nml)

O workflow do ZenithOS compila essa aplicação com o compilador Nebula, gera um ELF freestanding, incorpora o executável ao kernel e o executa como processo de user space. A demonstração atual valida a apresentação de um frame estático no framebuffer. A integração de eventos, Signals e estados dinâmicos é exercitada separadamente em `examples/integrated/integrated_demo.nbx` sobre a superfície CPU; a captura de entrada e o event loop do ZenithOS ainda precisam ser conectados a esse ciclo.

O renderer, parser, IR, layout e reatividade continuam implementados em Nebula. O pequeno runtime C do executável é somente uma camada freestanding de ABI/memória para o código C gerado pelo compilador; não é um renderer nem um backend C da linguagem NML.

## CI

O workflow instala o compilador Nebula pelo instalador oficial, sem fazer checkout do repositório Nebula. O backend C11 é usado somente para compilar e executar o programa de testes da implementação NML; não é backend de produto da NML.

**Fase 1 concluída (100%). Fase 2 concluída (100%). Fase 3 concluída (100%).** A suíte automatizada valida a linguagem, IR, layout, reatividade, rasterização, integração ABI do framebuffer, biblioteca padrão e geração de artefatos web estáticos. A versão inicial da biblioteca padrão é `1.0.0` (`VERSION`).


## Fase 3 — Biblioteca padrão e ecossistema

**Status: concluída — 100%.** A Fase 3 foi implementada e validada em GitHub Actions (run [#52291524230](https://github.com/korczaktech/Nebula-Markup-Language/actions/runs/52291524230)). A versão inicial `1.0.0` está registrada em `VERSION` e `CHANGELOG.md`.

Entregas em módulos Nebula separados:

- `source/biblioteca_padrao.nbx`: catálogo versionado e registro explícito dos módulos oficiais;
- `source/stdlib_texto.nbx`: utilitários de texto e escaping HTML;
- `source/stdlib_cores.nbx`: validação e normalização hexadecimal;
- `source/stdlib_recursos.nbx`: resolução de recursos locais confinada à raiz autorizada;
- `source/web.nbx`: conversão estática explícita para HTML5/CSS e gravação de `index.html` + `nml.css`;
- `testes/fase3_testes.nbx`: testes automatizados da biblioteca e conversor;
- `source/site_web_build.nbx` e `.github/workflows/pages.yml`: build e publicação manual do site estático;
- `examples/site_web.nml`: exemplo de documento preparado para GitHub Pages.

A documentação completa está em [Biblioteca padrão e web](Biblioteca-Padrao-e-Web-NML.md). O workflow manual [pages.yml](.github/workflows/pages.yml) gera e publica o exemplo no GitHub Pages após habilitar a fonte **GitHub Actions** em Settings → Pages. O conversor exige `importar(web): { biblioteca: "nml.web"; };` e uma declaração `conversao(... destino: "html" ...)`. Expressões e recursos sem equivalência estática são rejeitados; o renderer nativo não chama o conversor.


Integração com sistema operacional freestanding: [ZenithOS](docs/ZENITHOS-FREESTANDING.md).

### Runtime integrado com Nebula e NSL

O módulo `source/nml_integrated_runtime.nbx` oferece `nml_integrated_frame`, que coordena processamento reativo, layout com Style-IR v2 e renderização incremental/completa usando o contexto gráfico compartilhado da NML. A demonstração `examples/integrated/integrated_demo.nbx` exercita lógica Nebula, evento NML, atualização de Signal, redraw incremental com alteração de pixels e redraw completo após mudança de estado NSL. O workflow `integration-runtime.yml` compila e executa essa aplicação como um binário nativo único.

Preview estático no Linux: `nml preview app.nml app.nslir 1280 800 preview.ppm` gera o PPM e abre o visualizador padrão quando `xdg-open` está disponível.

Sem estilos NSL, use `-` no lugar da Style-IR: `nml preview app.nml - 800 600 preview.ppm`.
