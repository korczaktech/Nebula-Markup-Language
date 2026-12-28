# Contrato NSL ↔ NML — Style-IR v1/v2

## Responsabilidades

- NSL resolve estilos, cascata, temas, tokens, estados, adaptações e animações.
- NSL emite Style-IR serializada sem exigir que a NML interprete arquivos `.nsl`.
- NML associa as propriedades ao elemento pelo ID numérico determinístico e aplica os valores antes do cálculo de layout.
- A NML mantém seu próprio layout e rasterizador CPU; o contrato não introduz DOM, HTML ou CSS.

## Versões aceitas

O leitor `nml_external_style_desserializar` aceita Style-IR v1 e v2.

Ambas as versões mantêm o mesmo cabeçalho e os registros-base:

```text
NSL-STYLE-IR|<version>|<node_count>|<property_count>
N|<node_id>|<element_id>|<tag>|<reference>|<property_start>|<property_count>
P|<node_id>|<name>|<value_kind>|<value>|<priority>|<origin>|<source_line>
```

A versão 2 acrescenta tabelas especializadas após os registros-base:

| Tag | Campos após a tag |
|---|---|
| C | node_id, property_index, argb_u32 |
| D | node_id, property_index, magnitude, unit |
| T | node_id, property_index, token_id, token_name, value |
| R | node_id, property_index, priority, origin |
| L / Y / A | node_id, property_index, property_name, value |
| S / B | node_id, property_index, state_or_adaptation, property_name, value |
| F | node_id, property_index, target |
| M | node_id, property_index, module_name, source |
| Q | node_id, property_index, resource_name, resource_value |

A v2 termina com `X|END|<specialized_record_count>`. O leitor verifica as tags, quantidades de campos e o rodapé. A NML não precisa reinterpretar os valores especializados para aplicar as propriedades visuais-base; os registros `P` continuam sendo a fonte de valores para o layout atual.

## Regras de integridade

- Versões aceitas: 1 e 2. Outras versões major são rejeitadas.
- IDs de nó e de elemento são não nulos e únicos.
- `property_start` e `property_count` descrevem faixas contíguas.
- Toda propriedade pertence a um nó existente e aparece na faixa declarada.
- Prioridade válida: 0 a 6.
- O documento completo é validado antes de qualquer aplicação; documento inválido nunca é aplicado parcialmente.
- Campos textuais usam o escape percentual definido pelo contrato NSL.

## Associação e APIs

`element_id` é o ID numérico do nó element produzido pela IR da NML. `tag` e `reference` são metadados para inspeção e diagnóstico; o ID é a chave de associação.

API de entrada:

```text
nml_external_style_desserializar(serializado)
```

API de layout:

```text
nml_layout_calcular_ir_com_estilos(documento, viewport, style_ir_serializada)
```

A NML aplica as propriedades visuais na árvore convertida antes da medição e distribuição do layout. O rasterizador CPU recebe o resultado do layout já estilizado.

## Propriedades visuais aplicadas

| Propriedade NSL | Campo visual NML |
|---|---|
| fundo | background_color |
| cor_texto | foreground_color |
| cor_borda | border_color |
| largura_borda | border_width |
| raio | corner_radius |
| opacidade | opacity |
| largura / altura | width / height |
| min_largura / max_largura | min_width / max_width |
| min_altura / max_altura | min_height / max_height |
| margem / preenchimento / espacamento | margin / padding / gap |
| direcao / alinhamento / distribuicao | direction / alignment / distribution |
| proporcao / posicao_x / posicao_y | aspect_ratio / position_x / position_y |
| recurso | resource |

Propriedades sem suporte no backend atual permanecem preservadas na Style-IR e geram diagnóstico no adaptador NSL. A NML não deve descartar silenciosamente valores durante a desserialização.

## Testes

A fixture `tests/fixtures/estilo_nsl_v2.ir` valida a leitura de registros especializados, IDs numéricos de tokens e aplicação das propriedades-base. A suíte verifica cor de fundo, raio, largura e altura do elemento e confirma o resultado no layout/rasterizador CPU.
