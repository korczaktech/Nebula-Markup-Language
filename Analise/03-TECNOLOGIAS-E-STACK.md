# 03 — Tecnologias recomendadas para a NML

## 1. Princípio de seleção

A meta não é adicionar o maior número possível de bibliotecas. É escolher motores especializados e maduros para que a NML não precise reinventar algoritmos que já foram resolvidos em escala industrial.

A linguagem, seus contratos, o compilador, o runtime e a orquestração continuam sendo responsabilidade da NML/Nebula. Uma biblioteca externa pode implementar um backend interno, mas não deve se tornar a sintaxe pública nem criar um segundo sistema de UI.

Antes de adotar qualquer dependência, avaliar licença, ABI, suporte a ZenithOS/freestanding, tamanho do binário, manutenção, vulnerabilidades, portabilidade e custo de integração com Nebula.

## 2. Stack recomendada

| Domínio | Tecnologia recomendada | Papel |
|---|---|---|
| Renderização 2D | [Skia](https://skia.org/docs/) | Rasterização, paths, imagens, texto e composição 2D |
| GPU de baixo nível | [Vulkan](https://docs.vulkan.org/guide/latest/what_is_vulkan.html) | Backend de GPU de alto desempenho e computação |
| Abstração GPU multiplataforma | [wgpu](https://docs.rs/wgpu/latest/wgpu/) como opção | Interface comum sobre Vulkan, Metal, D3D12 e OpenGL; também possui caminhos WebGPU/WebGL2 |
| Design do renderer | [Flutter Impeller](https://docs.flutter.dev/perf/impeller) como referência | Shaders pré-compilados, pipelines explícitos, cache controlado e previsibilidade |
| Shaping tipográfico | [HarfBuzz](https://harfbuzz.github.io/what-is-harfbuzz.html) | Converter Unicode em glifos posicionados corretamente |
| Rasterização de fontes | [FreeType](https://freetype.org/freetype2/docs/) | Carregar fontes e rasterizar glifos |
| Unicode e localização | [ICU](https://icu.unicode.org/) | Bidi, normalização, segmentação, locale, collation e formatação |
| Layout de referência | [Taffy](https://docs.rs/taffy/latest/taffy/) | Referência técnica para Flexbox, Grid e Block |
| Layout embutível alternativo | [Yoga](https://www.yogalayout.dev/docs/about-yoga) | Motor Flexbox com API C para integração ampla |
| Animação interativa | [Rive](https://rive.app/docs/getting-started/introduction) | Animações vetoriais, state machines e data binding como módulo opcional |
| Acessibilidade web | [WAI-ARIA 1.2](https://www.w3.org/TR/wai-aria/) | Modelo semântico para o backend web |
| Critério de acessibilidade | [WCAG 2.2](https://www.w3.org/TR/WCAG22/) | Referência de qualidade e conformidade de conteúdo/interface |

## 3. Renderização 2D: Skia

**Recomendação:** avaliar Skia como principal motor 2D por trás do backend NML em plataformas que suportem suas dependências.

Skia é uma biblioteca 2D multiplataforma usada por projetos como Chrome, Android e Flutter. Oferece uma API comum sobre diferentes plataformas e possui licença BSD.

Usos previstos:
- retângulos, paths e curvas;
- clipping e transforms;
- antialiasing;
- imagens e filtros;
- composição alfa;
- renderização de texto após shaping;
- rasterização CPU e aceleração GPU, conforme o backend disponível.

A NML deve manter seu modelo de cena e seu contrato de renderização. Skia é um executor interno, não a linguagem nem a API de componentes.

**Cuidado:** Skia não resolve por si só janelas, event loop, input, acessibilidade, layout ou ciclo de vida da aplicação.

## 4. GPU: Vulkan, Metal, Direct3D e wgpu

Vulkan é uma API moderna de gráficos e computação, com controle explícito e suporte multiplataforma. É poderosa, mas sua complexidade exige uma camada interna que esconda criação de recursos, sincronização, pipelines, filas e recuperação de dispositivo.

Arquitetura recomendada:
- interface NML de renderização;
- backend Skia;
- backend Vulkan onde suportado;
- backend Metal em plataformas Apple;
- backend Direct3D 12 em Windows;
- fallback de software;
- avaliar wgpu como camada de portabilidade, não adotá-la automaticamente.

O projeto não deve obrigar o usuário a escrever shaders ou gerenciar buffers para criar uma interface comum. Acesso GPU avançado pode existir em um módulo especializado, com permissões e limites.

A estratégia do Impeller é uma boa referência: compilar shaders e pipelines antecipadamente quando possível, manter cache explícito, instrumentar recursos e distribuir trabalho entre threads quando isso trouxer benefício mensurável.

## 5. Texto: HarfBuzz + FreeType + ICU

Esta é uma das integrações mais importantes para a qualidade global da NML.

- HarfBuzz faz shaping: converte sequências Unicode em glifos e posições corretas conforme fonte, script, idioma e direção.
- FreeType fornece carregamento e rasterização de fontes.
- ICU fornece algoritmos e dados de Unicode/internacionalização, incluindo bidi, normalização e segmentação.

O layout de texto deve ficar acima dessas bibliotecas e entregar ao renderer linhas, glifos, posições e métricas. A NML deve ter cache de shaping, cache de glifos e fallback de fontes.

O teste mínimo deve incluir português, inglês, árabe, hebraico, devanágari, tailandês, chinês, japonês, coreano e emoji com sequências combinadas.

## 6. Layout: Taffy e Yoga

Taffy implementa algoritmos Flexbox, Grid e Block e oferece uma arquitetura baseada em nós, estilos, resultados de layout e funções de medição. Yoga é um sistema embutível com API C, focado principalmente em Flexbox.

Recomendação:
- usar Taffy como referência de algoritmos, cobertura e casos de conformidade;
- avaliar Yoga quando a facilidade de integração por ABI C for mais importante;
- manter a semântica pública, unidades, diagnósticos e modelo de layout sob autoridade da NML;
- não expor diretamente structs ou nomes de propriedades dessas bibliotecas na sintaxe NML;
- decidir entre implementação própria Nebula e adaptador externo após protótipo e benchmark.

Há uma decisão de produto importante: se “implementação 100% em Nebula” significar que nenhum motor de terceiros pode executar algoritmos internos, Taffy/Yoga devem ser apenas referências e a NML implementará os algoritmos em Nebula. Se a regra permitir bibliotecas nativas como dependências internas, elas poderão ser encapsuladas por adaptadores.

## 7. Animação: Rive

Rive oferece ferramentas de design, animações, componentes reutilizáveis e máquinas de estado que reagem a dados e interação. É adequado como módulo opcional de conteúdo animado, não como substituto do sistema de animações NSL.

A divisão recomendada:
- NSL descreve estados, transições e parâmetros visuais do tema;
- NML hospeda o componente e integra entrada/estado;
- o runtime Rive executa um asset especializado;
- o renderer NML compõe o resultado.

A adoção exige avaliação de runtime, licença, formato de asset, suporte a ZenithOS e impacto no pacote.

## 8. Mídia e recursos

Adicionar por módulos opcionais, em vez de carregar todos os decodificadores no núcleo:

- PNG/JPEG/WebP/AVIF para imagens;
- SVG para vetores importados, com sanitização e limites;
- áudio com formatos e decodificadores selecionados;
- vídeo por FFmpeg ou integração equivalente, com aceleração de hardware quando disponível;
- cache de recursos e decodificação assíncrona;
- cancelamento, limites de memória e validação de arquivos.

Vídeo e áudio devem ser recursos do runtime, não propriedades decorativas sem ciclo de vida.

## 9. Acessibilidade

WAI-ARIA é referência para o backend web; WCAG 2.2 é referência de qualidade, não uma API nativa. Plataformas nativas exigem adaptadores específicos para suas APIs de acessibilidade.

A árvore semântica deve existir no runtime NML e fornecer papéis, nomes, descrições, valores, estados, ações e relações. O backend web converte essa semântica para HTML/ARIA; cada backend nativo traduz para a API do sistema correspondente.

## 10. O que não fazer

- Não colocar Vulkan na API pública de componentes.
- Não usar Skia como substituto de layout ou acessibilidade.
- Não usar HarfBuzz como se fosse um motor de layout de interface.
- Não misturar NSL com o sistema de composição de componentes.
- Não adotar uma dependência só por ser popular.
- Não tornar todos os recursos opcionais obrigatórios no binário mínimo.
- Não introduzir código Rust na implementação própria da NML sem uma decisão explícita que revise a regra de implementação em Nebula.
- Não exigir GPU para iniciar uma aplicação simples.

## 11. Sequência de adoção

1. Prototipar buffer e renderer CPU eficiente.
2. Prototipar Skia em Linux e comparar com o renderer atual.
3. Integrar HarfBuzz/FreeType/ICU em um módulo de texto isolado.
4. Construir a API de backend GPU e validar Vulkan.
5. Comparar Taffy e Yoga com os requisitos do layout NML.
6. Implementar adaptadores de acessibilidade e janelas por plataforma.
7. Só então adicionar runtimes de animação e mídia especializados.

## 12. Referências técnicas

- Skia: https://skia.org/docs/
- Vulkan Guide: https://docs.vulkan.org/guide/latest/what_is_vulkan.html
- wgpu: https://docs.rs/wgpu/latest/wgpu/
- Impeller: https://docs.flutter.dev/perf/impeller
- HarfBuzz: https://harfbuzz.github.io/what-is-harfbuzz.html
- FreeType: https://freetype.org/freetype2/docs/
- ICU: https://icu.unicode.org/
- Taffy: https://docs.rs/taffy/latest/taffy/
- Yoga: https://www.yogalayout.dev/docs/about-yoga
- Rive: https://rive.app/docs/getting-started/introduction
- WAI-ARIA: https://www.w3.org/TR/wai-aria/
- WCAG 2.2: https://www.w3.org/TR/WCAG22/
