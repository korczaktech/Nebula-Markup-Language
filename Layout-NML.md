# Motor de Layout NML

## Escopo

Implementação da Etapa 2 da Fase 2. O módulo calcula a geometria da árvore visual NML sem desenhar pixels, abrir janelas ou depender de HTML, DOM, CSS ou navegador. A apresentação gráfica e o backend de plataforma pertencem à Etapa 4.

## API pública

- `NmlLayoutNode`: nó normalizado da árvore visual.
- `NmlLayoutBox`: resultado geométrico de um nó.
- `NmlLayoutViewport`: largura, altura e densidade lógica do destino.
- `NmlLayoutResult`: resultado e diagnósticos.
- `nml_layout_elemento_visual(tag)`: consulta o catálogo visual.
- `nml_layout_converter_ir(no)`: converte um elemento IR para a árvore de layout.
- `nml_layout_calcular(arvore, viewport)`: mede e posiciona uma árvore normalizada.
- `nml_layout_calcular_ir(documento, viewport)`: entrada integrada a partir da IR.
- `nml_layout_aplicar_heranca(no, alinhamento, distribuicao, espacamento)`: resolve a propagação de propriedades visuais.

## Catálogo de elementos

O catálogo inicial registra: `janela`, `painel`, `linha`, `coluna`, `texto`, `botao`, `campo`, `imagem`, `lista`, `rolagem`, `formulario`, `cartao`, `separador`, `espacador` e `controle`.

`linha` usa fluxo horizontal. `coluna`, `janela`, `painel`, `lista`, `rolagem`, `formulario` e `cartao` usam fluxo vertical por padrão. Elementos de conteúdo usam sobreposição por padrão.

## Medidas e coordenadas

A geometria interna usa milipontos lógicos: 1 dp = 1000 unidades internas. O viewport recebe largura, altura e densidade em milésimos.

- `dp`: unidade lógica.
- `px`: convertido para unidade lógica pela densidade do viewport.
- `%`: proporção da dimensão de referência do contêiner.
- `automatico`: dimensão intrínseca derivada dos filhos.
- `minimo` e `maximo`: limites relativos à dimensão de referência.
- `min_largura`, `max_largura`, `min_altura`, `max_altura`: restrições.
- `proporcao`: relação largura/altura para dimensões automáticas.
- `posicao_x` e `posicao_y`: deslocamentos locais relativos.

`margem` e `preenchimento` são valores uniformes aplicados aos quatro lados. `espacamento` define a distância entre filhos no eixo principal.

## Fluxos e alinhamento

- `direcao: "horizontal"`: filhos em linha.
- `direcao: "vertical"`: filhos em coluna.
- `direcao: "sobreposicao"`: filhos compartilham a área interna.
- `alinhamento`: `inicio`, `centro`, `fim` ou `esticar`.
- `distribuicao`: `inicio`, `centro`, `fim` ou `espaco_entre`.

Alinhamento, distribuição e espaçamento são propagados para descendentes quando não definidos explicitamente no nó. Valores explícitos no nó substituem os herdados.

## Determinismo e limites

A ordem da árvore de entrada é preservada. As operações usam aritmética inteira em milipontos para evitar diferenças de ponto flutuante. A validação rejeita IDs zero, relações pai-filho inconsistentes, tags fora do catálogo, valores de enumeração inválidos, unidades desconhecidas, proporções inválidas e especificações de medida acima de 64 bytes. A profundidade máxima da árvore é 512. Caixas com preenchimento maior que a dimensão disponível recebem área interna zero, sem underflow. Todos os elementos visuais do nível raiz são preservados.

## Testes

A suíte automatizada cobre LAY-001 a LAY-015: integração AST/IR → árvore visual → geometria, catálogo, viewport inválido, determinismo, fluxos horizontal/vertical/sobreposição, conversão px por densidade, percentuais, limites mínimo/máximo, dimensões automáticas, proporção, margem, preenchimento, espaçamento, alinhamento, distribuição, deslocamentos, herança, validação de unidades, múltiplas raízes visuais e caixas com preenchimento excedente.

## Limites deliberados desta etapa

Este motor calcula caixas e coordenadas. Não rasteriza texto, não mede glifos com uma fonte real, não desenha superfícies, não processa entrada do usuário, não anima e não conversa com APIs gráficas do ZenithOS. Esses itens pertencem à Etapa 4 e à Etapa 3 conforme o roadmap. A medição intrínseca de conteúdo textual real dependerá das métricas fornecidas pelo backend gráfico na etapa de renderização.
