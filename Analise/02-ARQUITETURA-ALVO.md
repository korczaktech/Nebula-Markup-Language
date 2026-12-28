# 02 — Arquitetura-alvo da NML

## 1. Objetivo arquitetural

A NML deve ser uma linguagem declarativa de interfaces e experiências gráficas. Seu programa descreve estrutura, semântica, layout, interação, recursos e capacidades visuais. O runtime decide como materializar essa descrição em cada plataforma.

A NML não deve expor detalhes de Vulkan, Skia, Wayland, Direct3D, HTML ou APIs de sistema na sintaxe básica. Esses detalhes pertencem a adaptadores e bibliotecas de plataforma.

## 2. Modelo de camadas

```text
Documento NML
    |
    v
Leitor UTF-8 + Source Map
    |
    v
Lexer -> Parser -> AST
    |
    v
Validação estrutural e semântica
    |
    +--> Schemas de elementos e propriedades
    +--> Tipos e expressões
    +--> Resolução de módulos/componentes/recursos
    |
    v
IR tipada e versionada
    |
    v
Compilador de UI / expansão de componentes
    |
    v
Runtime de interface
    +--> Estado e Signals
    +--> Scheduler / transações por frame
    +--> Eventos / foco / gestos
    +--> Ciclo de vida / tarefas assíncronas
    |
    +--> Layout e medição
    +--> Texto e internacionalização
    +--> Árvore semântica de acessibilidade
    +--> Recursos e mídia
    |
    v
Scene Graph / Display List / Render Graph
    |
    +--> Renderer CPU de referência
    +--> Renderer GPU (Skia + API de GPU)
    |
    v
Adaptador de plataforma
    +--> ZenithOS
    +--> Linux
    +--> Windows
    +--> macOS
    +--> Android
    +--> iOS
    +--> Web opcional
```

Cada camada deve possuir contrato, versão, testes e diagnósticos próprios. O parser não deve conhecer a GPU; o layout não deve depender de uma janela; o renderer não deve reinterpretar a fonte NML; a acessibilidade não deve ser inferida somente a partir dos pixels.

## 3. Compilação e dados

### 3.1 Contexto de compilação isolado

Cada chamada de análise deve receber um `NmlCompilationContext` com:
- fonte e arquivo atual;
- cursor do lexer e estado do parser;
- AST e tabela de símbolos;
- diagnósticos;
- esquemas e funções registradas;
- grafo de importações e cache;
- opções de compatibilidade e limites.

Não deve existir estado global mutável que misture duas compilações.

### 3.2 AST e IR

A AST deve continuar preservando a sintaxe original, a origem e a hierarquia. A IR deve representar o programa validado e pronto para execução.

A versão futura da IR deve usar:
- valores tipados (texto, inteiro, decimal, booleano, cor, dimensão, duração, referência, lista, objeto e valores especializados);
- opcodes estáveis;
- referências por ID/índice;
- spans de origem;
- versão de schema;
- tabela de recursos;
- metadados de capacidade do backend.

A estrutura plana em arena é recomendada para avaliação, mas deve ser comparada com a árvore atual por benchmarks antes de ser adotada definitivamente.

### 3.3 Identidade estável

Separar três conceitos:
1. ID de nó na IR de uma compilação;
2. identidade lógica de um componente/instância durante a vida da aplicação;
3. handle de recurso gráfico.

A identidade lógica deve ser estável durante atualização e reordenação de listas quando houver chave explícita. IDs sequenciais de pré-ordem são úteis para compilação e diagnóstico, mas não bastam como identidade de runtime.

## 4. Componentes

O sistema de componentes deve suportar:
- parâmetros tipados, obrigatórios e opcionais;
- valores padrão e validação;
- composição e slots nomeados;
- estado local por instância;
- ciclo de vida previsível;
- eventos e contratos de saída;
- componentes assíncronos com cancelamento;
- bibliotecas de componentes versionadas;
- composição profunda sem herança rígida;
- chaves estáveis em listas e repetição.

A regra deve ser composição antes de herança. O usuário deve conseguir criar componentes reutilizáveis sem precisar registrar cada combinação como palavra reservada.

## 5. Runtime e reatividade

O runtime deve funcionar em ciclos previsíveis:

1. receber eventos e comandos;
2. executar handlers e lógica delegada ao Nebula;
3. aplicar alterações de estado em uma transação;
4. propagar dependências;
5. classificar invalidações;
6. recalcular layout somente quando necessário;
7. atualizar texto/recursos quando necessário;
8. produzir a lista de desenho;
9. renderizar e apresentar o frame;
10. liberar recursos temporários e publicar métricas.

Cada alteração deve informar se invalida:
- somente pintura;
- texto e medição;
- layout;
- recursos;
- árvore semântica;
- estrutura de componentes.

Isso evita recalcular tudo para uma mudança de cor e evita apenas redesenhar pixels quando a geometria deveria mudar.

Signals devem carregar valores tipados, versões, origem e ciclo de vida. Dependências precisam ser rastreáveis e diagnosticáveis. Atualizações em lote devem ser atômicas do ponto de vista visual, para impedir frames com metade do estado antigo e metade do novo.

O Nebula permanece responsável pela lógica de aplicação. A NML oferece mecanismos declarativos e contratos de evento; a integração não deve transformar a NML em uma segunda linguagem de lógica geral.

## 6. Eventos e interação

O sistema de eventos deve definir:
- captura, alvo e propagação por ancestrais;
- cancelamento e prevenção de ação padrão;
- foco e ordem de tabulação;
- captura e liberação de ponteiro;
- ponteiro, toque, caneta, teclado, gamepad e acessibilidade;
- gestos de alto nível;
- composição de texto e IME;
- repetição de tecla e navegação por teclado;
- estados hover, pressed, focused, disabled e selected;
- fila limitada, prioridade, backpressure e descarte.

O event loop pertence ao host da plataforma, mas o protocolo de eventos e o ciclo de atualização pertencem ao runtime NML. A aplicação não deve precisar inventar um event loop diferente para cada backend.

## 7. Layout

O motor deve adotar um modelo de medição e disposição em duas etapas:

- **Measure:** calcula tamanho intrínseco e limites sob espaço disponível.
- **Arrange:** posiciona filhos dentro da caixa atribuída.

Paradigmas necessários:
- fluxo horizontal e vertical;
- Flexbox;
- Grid;
- constraints e proporções;
- overlay/stack;
- posicionamento absoluto e relativo;
- alinhamento e distribuição;
- min/max e tamanho intrínseco;
- rolagem, viewport e virtualização;
- adaptação por tamanho do contêiner e capacidade do dispositivo.

Unidades devem ser valores tipados. `dp`, `px`, percentuais, unidades relativas à tipografia e unidades físicas não devem ser misturados silenciosamente. A especificação deve definir arredondamento, escala, overflow, resolução de conflitos e comportamento em ausência de espaço.

## 8. Texto e internacionalização

A camada de texto deve ser independente do renderer e responsável por:
- validar e processar UTF-8;
- segmentar texto em graphemes e palavras;
- resolver direção e bidi;
- selecionar script, idioma e fonte;
- fazer shaping e posicionamento de glifos;
- fallback de fontes e emoji;
- quebra de linha e hifenização;
- métricas reais e medição intrínseca;
- fontes variáveis e recursos tipográficos;
- renderização de texto em escala e densidade corretas.

HarfBuzz, FreeType e ICU são candidatos para essas responsabilidades. A API NML deve expor conceitos de texto, não os tipos internos dessas bibliotecas.

## 9. Estilos e NSL

A fronteira deve permanecer clara:
- NML: estrutura, semântica, identidade, layout, estados de interação, ciclo de vida e eventos.
- NSL: tokens, temas, regras visuais, estados visuais, animações e adaptações de estilo.
- Nebula: lógica, dados, orquestração e operações da aplicação.

A integração deve continuar usando Style-IR versionada. A NML valida a Style-IR e aplica os resultados ao seu próprio modelo visual; não deve criar um segundo parser NSL nem um sistema concorrente de cascata.

## 10. Scene graph e renderização

O renderer deve consumir uma representação visual derivada do layout, não a AST. A scene graph deve armazenar transforms, clipping, opacidade, ordem de composição, paths, texto, imagens, efeitos e recursos.

O sistema de renderização deve ter:
- display list ou comandos de desenho cacheáveis;
- damage tracking por regiões;
- renderização incremental correta com elementos sobrepostos;
- cache de glifos, imagens e shaders;
- superfícies e texturas reutilizáveis;
- composição alfa e espaços de cor;
- paths vetoriais, antialiasing, cantos, sombras e filtros;
- CPU fallback;
- GPU backend com sincronização e ciclo de vida explícitos;
- recuperação de perda de dispositivo;
- métricas por frame.

A implementação não deve pressupor que toda plataforma tenha GPU moderna. A capacidade do backend deve ser consultável e a aplicação deve poder escolher um nível mínimo de recursos.

## 11. Acessibilidade

Acessibilidade deve ser uma projeção semântica paralela à scene graph. Cada componente interativo precisa expor papel, nome, descrição, valor, estado, relações, ações e posição lógica.

O runtime deve manter uma árvore acessível atualizada com o estado da interface. Adaptadores nativos traduzem essa árvore para as APIs de cada sistema. O backend web traduz semântica para HTML e WAI-ARIA quando aplicável.

Não basta gerar atributos: é necessário testar navegação por teclado, leitor de tela, contraste, foco, movimento reduzido, escala de texto e atualização dinâmica.

## 12. Host e plataformas

Definir uma interface interna de plataforma com:
- criação e destruição de janelas/superfícies;
- escala e densidade;
- event loop e relógio monotônico;
- input normalizado;
- composição/apresentação;
- clipboard e drag-and-drop;
- IME;
- acessibilidade;
- notificações e permissões;
- recursos de sistema autorizados.

ZenithOS deve ser o primeiro adaptador completo, mas os contratos devem ser independentes do seu framebuffer. Linux deve priorizar Wayland e manter caminhos de compatibilidade quando necessários. Windows, macOS, Android e iOS podem ser introduzidos progressivamente.

## 13. Segurança

- permissões explícitas por capacidade;
- recursos confinados a raízes autorizadas;
- carregamento de módulos com política de confiança;
- limites de memória, profundidade, tempo e tamanho;
- validação de imagens, fontes e mídia;
- isolamento entre instâncias;
- cancelamento e descarte seguro de tarefas;
- nenhum acesso irrestrito ao sistema de arquivos, rede, câmera ou microfone;
- diagnósticos sem vazamento de dados sensíveis.

## 14. Web opcional

O caminho web deve continuar sendo um backend separado.

Duas modalidades são possíveis:
1. **Exportação estática:** mantém o conversor atual NML → HTML5/CSS e rejeita recursos sem equivalência estática.
2. **Runtime web opcional:** compila/empacota a IR e um runtime WebAssembly/Canvas/WebGPU para preservar parte do comportamento dinâmico.

A segunda modalidade é uma expansão futura, não uma obrigação do núcleo nem uma substituição do conversor atual. Deve ter política de compatibilidade e segurança própria.

## 15. Regra de arquitetura

Nenhuma biblioteca externa pode definir a linguagem pública NML. Tecnologias como Skia, HarfBuzz, FreeType, ICU, Taffy, Yoga, Vulkan ou Rive podem ser motores internos, sempre atrás de interfaces NML estáveis e versionadas.
