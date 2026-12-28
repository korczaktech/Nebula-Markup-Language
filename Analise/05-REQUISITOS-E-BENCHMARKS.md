# 05 — Requisitos, qualidade e benchmarks da NML

## 1. Como definir “melhor linguagem gráfica”

A NML só poderá sustentar uma posição de liderança quando demonstrar resultados reproduzíveis em seis dimensões:

1. **Expressividade:** construir interfaces simples e aplicações complexas com abstrações pequenas e consistentes.
2. **Desempenho:** startup, layout, atualização, renderização e consumo de memória competitivos.
3. **Qualidade gráfica:** texto correto, composição, imagens, vetores, animação e consistência visual.
4. **Acessibilidade:** navegação, semântica e integração real com tecnologias assistivas.
5. **Portabilidade:** comportamento previsível entre sistemas, com recursos declarados por capacidade.
6. **Produtividade:** documentação, diagnósticos, tooling, componentes e facilidade de manutenção.

Nenhum benchmark isolado prova superioridade geral. A comparação deve usar aplicações equivalentes, mesma máquina, mesma resolução, mesma qualidade visual e metodologia pública.

## 2. Matriz de capacidade

| Domínio | Requisito mínimo para maturidade |
|---|---|
| Linguagem | Gramática versionada, tipos, diagnósticos, recuperação e compatibilidade |
| Componentes | Parâmetros, slots, composição, estado e lifecycle |
| Layout | Medição intrínseca, Flexbox, Grid, constraints e rolagem |
| Texto | Unicode, bidi, shaping, fontes e métricas |
| Renderização | CPU + GPU, composição, clipping, paths e cache |
| Reatividade | Atualização transacional e invalidação por categoria |
| Input | Mouse, teclado, toque, caneta, IME e foco |
| Acessibilidade | Árvore semântica e APIs nativas |
| Mídia | Imagem, áudio e vídeo por módulos |
| Plataformas | Host real com event loop e janela/superfície |
| Web | Exportação estática e modalidade dinâmica opcional |
| Ferramentas | LSP, formatter, debugger, inspector e profiler |
| Segurança | Permissões, limites e isolamento de instâncias |

## 3. Workloads de referência

Criar uma suíte comum de aplicações de benchmark:

- **UI mínima:** janela, texto e botão; mede startup e custo mínimo.
- **Dashboard:** cartões, tabelas, gráficos e filtros; mede layout e atualização.
- **Lista extensa:** 10 mil a 100 mil registros com virtualização; mede memória e scroll.
- **Formulário:** validação cruzada, foco, teclado, IME e acessibilidade.
- **Texto internacional:** parágrafos longos em múltiplos scripts, fontes e bidi.
- **Animação:** muitos elementos animados e transições de estado.
- **Mídia:** imagens grandes, vídeo e áudio, incluindo decodificação assíncrona.
- **Árvore profunda:** estruturas aninhadas, componentes e invalidações locais.
- **Janela redimensionável:** alteração contínua de viewport, densidade e escala.
- **Acessibilidade:** leitor de tela, navegação por teclado e atualização de estados.

Cada workload deve ter implementação NML e implementações equivalentes em frameworks de comparação. Os dados, dimensões e operações devem ser idênticos.

## 4. Métricas obrigatórias

### Compilação e inicialização
- tempo de análise léxica/sintática;
- tempo de validação e resolução;
- tempo de AST → IR;
- tempo de preparação do runtime;
- cold start e warm start;
- tamanho do binário e dos módulos carregados.

### Layout
- tempo total e por nó;
- número de nós recalculados;
- quantidade de medições de texto;
- tempo de scroll e reconciliação;
- custo de alterações locais versus alterações globais.

### Renderização
- tempo de CPU e GPU por frame;
- p50, p95 e p99 do frame time;
- frames perdidos;
- latência de input até apresentação;
- área de pixels redesenhada;
- draw calls, passes, uploads e cache hit rate;
- custo de fallback de GPU para CPU.

### Memória e recursos
- memória residente do processo;
- bytes por superfície;
- memória de texturas e fontes;
- pico durante resize e troca de janela;
- memória retida após descarte;
- tempo de decodificação e cache.

### Confiabilidade
- crash rate em testes longos;
- vazamentos após criar/destruir instâncias;
- comportamento com dispositivo GPU perdido;
- consistência de pixels CPU/GPU;
- determinismo de layout;
- compatibilidade de IR e assets entre versões.

## 5. Orçamentos de frame

Referências temporais:
- 60 Hz: aproximadamente 16,67 ms por frame.
- 120 Hz: aproximadamente 8,33 ms por frame.

Metas propostas para workloads de referência:
- p95 dentro do orçamento do refresh rate declarado;
- nenhum crescimento ilimitado de memória durante interação prolongada;
- nenhuma alocação não planejada em hot paths após aquecimento, sempre que tecnicamente viável;
- atualizações locais não devem forçar recomposição integral sem justificativa;
- renderer CPU deve manter funcionamento correto mesmo que não atinja o mesmo desempenho do GPU.

Essas metas devem ser ajustadas por classe de hardware. Não comparar um notebook de entrada com uma GPU de desktop e declarar superioridade.

## 6. Memória de superfície

O formato atual usa valores `u64` para pixels ARGB32. Como referência matemática, uma superfície de 1920×1080 requer cerca de 7,9 MiB em RGBA de 32 bits, mas aproximadamente 15,8 MiB se cada pixel ocupar 64 bits, sem contar overhead. No limite atual de 16.777.216 pixels, a lista de u64 representa 128 MiB de conteúdo bruto.

A evolução deve:
- usar armazenamento de 32 bits quando o formato permitir;
- declarar stride;
- suportar buffers contíguos;
- reutilizar superfícies;
- limitar cópias;
- medir double/triple buffering;
- documentar orçamento de memória por plataforma.

## 7. Testes de conformidade

### Linguagem
- corpus válido e inválido;
- múltiplos diagnósticos;
- resolução de imports;
- segurança de caminhos;
- compatibilidade entre versões;
- execução concorrente e instâncias isoladas.

### Layout
- casos normativos;
- limites e overflow;
- Flexbox/Grid;
- texto intrínseco;
- resize e densidade;
- rolagem e virtualização;
- testes diferenciais contra motores de referência.

### Texto
- corpus multilíngue;
- bidi;
- fontes variáveis;
- ligaduras e marcas combinantes;
- emoji;
- quebra de linha e fallback.

### Renderização
- golden images;
- tolerância definida por backend;
- clipping e composição;
- superfícies grandes;
- perda de GPU;
- CPU/GPU equivalentes dentro da tolerância.

### Acessibilidade
- árvore semântica completa;
- ordem de foco;
- navegação por teclado;
- leitor de tela;
- contraste e escala;
- movimento reduzido;
- formulários e mensagens de erro.

## 8. Comparação com outras tecnologias

Comparar com Flutter/Impeller, Qt Quick, SwiftUI, Jetpack Compose, React Native e soluções web modernas. Cada comparação deve declarar:
- versão de cada tecnologia;
- sistema operacional e hardware;
- compilação release;
- resolução e refresh rate;
- quantidade e tipo de elementos;
- qualidade tipográfica;
- configuração de GPU;
- cache frio ou quente;
- número de execuções e dispersão;
- código e dados usados.

A comparação deve incluir produtividade: linhas de código, tempo de implementação, complexidade de estado, facilidade de criar componentes e quantidade de código específico da plataforma.

## 9. Critérios para anunciar liderança

Não anunciar “mais rápida”, “mais acessível” ou “mais completa” com base em impressão visual. Cada afirmação precisa apontar para:
- benchmark público;
- metodologia reproduzível;
- versões comparadas;
- limitações conhecidas;
- resultados por plataforma.

A meta não é vencer todos os frameworks em todos os cenários. É ser uma opção superior em um conjunto claro de tarefas, sem sacrificar portabilidade, acessibilidade e facilidade de uso.
