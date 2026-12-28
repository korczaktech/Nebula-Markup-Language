# Modelo Visual e Motor de Layout da NML

## Escopo

Este documento especifica a Etapa 2 da Fase 2: catálogo de elementos visuais, conversão da IR em árvore visual, medição e cálculo geométrico determinístico. A implementação está em Nebula no repositório NML.

O motor produz caixas e coordenadas lógicas. Ele não rasteriza pixels, não desenha texto, não processa eventos e não depende de HTML, CSS, DOM ou navegador. Métricas reais de glifos, superfícies e apresentação pertencem à etapa de renderização nativa.

## Unidade geométrica

Todas as coordenadas e dimensões calculadas são inteiros em milipontos lógicos: 1 dp = 1000 unidades. O cálculo usa aritmética inteira para manter resultados determinísticos e evitar diferenças de ponto flutuante.

O viewport é fornecido por NmlLayoutViewport:
- width: largura lógica disponível;
- height: altura lógica disponível;
- density_milli: densidade do destino, em milésimos.

Largura, altura ou densidade iguais a zero, ou viewport fora do limite numérico suportado, são rejeitados com NML-LAY-008.

## Catálogo visual

O catálogo inicial reconhece:
- janela;
- painel;
- linha;
- coluna;
- texto;
- botao;
- campo;
- imagem;
- lista;
- rolagem;
- formulario;
- cartao;
- separador;
- espacador;
- controle.

Uma tag não registrada é rejeitada com NML-LAY-003. A direção padrão é horizontal para linha, sobreposição para elementos de conteúdo simples (texto, botao, campo, imagem, separador e espacador) e vertical para os demais containers.

## Propriedades de layout

O conversor IR → árvore visual reconhece as seguintes propriedades:

| Propriedade NML | Campo do modelo | Finalidade |
|---|---|---|
| largura | width | Largura desejada |
| altura | height | Altura desejada |
| min_largura | min_width | Limite mínimo de largura |
| max_largura | max_width | Limite máximo de largura |
| min_altura | min_height | Limite mínimo de altura |
| max_altura | max_height | Limite máximo de altura |
| margem | margin | Margem uniforme |
| preenchimento | padding | Preenchimento uniforme |
| espacamento | spacing | Espaço entre filhos |
| direcao | direction | vertical, horizontal ou sobreposicao |
| alinhamento | alignment | inicio, centro, fim ou esticar |
| distribuicao | distribution | inicio, centro, fim ou espaco_entre |
| proporcao | aspect_ratio | Relação largura/altura |
| posicao_x | offset_x | Deslocamento horizontal local |
| posicao_y | offset_y | Deslocamento vertical local |

Valores de medida aceitos:
- número simples ou com dp: unidade lógica;
- px: convertido para dp usando density_milli do viewport;
- %: percentual da dimensão de referência;
- automatico: medição intrínseca;
- minimo e maximo: limites relativos à referência.

As medidas numéricas aceitam até três casas decimais, pois a geometria é armazenada em milipontos. A parte inteira é limitada a 999999; percentuais são limitados a 1000%. Proporções são números positivos sem unidade, também limitados a 1000. Valores fora desses formatos são rejeitados com NML-LAY-007.

O limite aritmético do motor é inferior a 1.000.000.000 dp (1.000.000.000.000 milipontos). Viewports e resultados intermediários que atingem esse limite são rejeitados com NML-LAY-010, em vez de sofrer wraparound ou saturação silenciosa. A densidade deve ser positiva e permanecer no intervalo numérico suportado.

## Fluxos e posicionamento

- vertical: filhos são empilhados no eixo Y;
- horizontal: filhos são posicionados no eixo X;
- sobreposicao: filhos compartilham a área do container.

A ordem original dos filhos é preservada. O espaçamento é aplicado entre filhos nos fluxos horizontal e vertical. Alinhamento controla a posição transversal; distribuição controla o espaço livre no eixo principal.

Quando alinhamento, distribuição ou espaçamento não são definidos em um nó, o valor efetivo é herdado do pai. Valores explícitos do filho são preservados. Margens, preenchimentos e dimensões não são herdados.

Percentuais de largura/altura são resolvidos pela referência interna do pai quando ela é conhecida; em containers com dimensão automática, a área disponível recebida é usada para quebrar a dependência circular. Margens e preenchimentos percentuais usam a largura de referência do pai. Espaçamento usa a largura interna do container.

Os deslocamentos posicao_x e posicao_y são locais e não alteram a posição dos irmãos. Seus percentuais usam, respectivamente, a largura e a altura internas do pai.

## Medição e restrições

nml_layout_medida_intrinseca calcula o tamanho necessário a partir dos filhos:
- em fluxo horizontal, soma as larguras e usa a maior altura;
- em fluxo vertical, soma as alturas e usa a maior largura;
- em sobreposição, usa a maior largura e a maior altura.

Espaçamento, preenchimento e margem são incorporados à medição. Dimensões automáticas usam esse resultado. Limites mínimo/máximo restringem o resultado; quando o mínimo excede o máximo, o motor emite NML-LAY-011 e rejeita o cálculo. O alinhamento esticado respeita os limites do filho. proporcao resolve a dimensão automática quando a outra dimensão está definida. A proporção exige um número positivo sem unidade.

A medição de conteúdo textual baseada em métricas reais de fonte não é realizada nesta etapa; ela depende do sistema de texto do backend gráfico na Etapa 4.

Se margem ou preenchimento forem maiores que a caixa disponível, a área de conteúdo é limitada a zero. O cálculo não pode produzir underflow em dimensões sem sinal.

## APIs

- nml_layout_elemento_visual(tag): consulta o catálogo.
- nml_layout_converter_ir(no): converte um nó de elemento IR em nó visual.
- nml_layout_aplicar_heranca(no, alinhamento_pai, distribuicao_pai, espacamento_pai): resolve propriedades herdáveis.
- nml_layout_medida_intrinseca(no, largura_referencia, altura_referencia, density_milli, profundidade): mede uma subárvore.
- nml_layout_calcular(raiz, viewport): calcula a geometria de uma árvore visual.
- nml_layout_calcular_ir(documento, viewport): converte a IR inteira e calcula a geometria.

nml_layout_calcular_ir preserva todos os elementos visuais do primeiro nível do documento em um container raiz sintético. Assim, irmãos no nível superior não são descartados.

## Diagnósticos e limites

Os diagnósticos NML-LAY-001 a NML-LAY-009 cobrem profundidade, identidade/hierarquia, catálogo, direção, alinhamento, distribuição, medidas, viewport e ausência de elemento visual raiz. NML-LAY-010 indica que o limite aritmético foi atingido; NML-LAY-011 indica limites mínimo/máximo inconsistentes.

A profundidade máxima da árvore é 512 níveis. Cada especificação de medida é limitada a 64 bytes. IDs são verificados durante a caminhada da árvore, mantendo uma lista de identidades já vistas. Operações de soma e multiplicação usam limites explícitos e geram diagnóstico quando o resultado excederia a faixa suportada. Filhos maiores que a área disponível são ancorados no início quando centralização ou alinhamento final exigiriam subtração negativa; o cálculo não produz underflow.

## Testes

A suíte da Etapa 2 cobre LAY-001 a LAY-030:
- conversão IR → árvore visual e preservação de todas as propriedades;
- catálogo e viewport;
- determinismo e hierarquia;
- fluxos horizontal, vertical e sobreposição;
- conversão de px e medidas percentuais relativas ao pai;
- dimensões automáticas, proporções nos dois sentidos e limites;
- margem, preenchimento, espaçamento, alinhamento e distribuição;
- herança, offsets percentuais e esticamento com restrições;
- unidades, precisão decimal e proporções inválidas;
- IDs duplicados e limites numéricos;
- prevenção de underflow em áreas de conteúdo e alinhamento sobreposto.

O executor de testes é compilado pelo Nebula e usa C11 apenas como harness de execução dos testes. C11 não é backend de produto nem renderer da NML.
