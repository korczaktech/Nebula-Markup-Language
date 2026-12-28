# Contrato de integração NSL — Style-IR v1

A NML aceita uma Style-IR serializada pela NSL. A gramática e o compilador NSL permanecem no repositório da NSL; a NML implementa somente o leitor do contrato e a associação com a sua própria árvore de elementos.

## APIs

- nml_external_style_desserializar(serializado): valida cabeçalho, versão, registros e contagens.
- nml_layout_calcular_ir_com_estilos(documento, viewport, style_ir_serializada): converte a IR NML para árvore visual, associa propriedades NSL por ID numérico, aplica-as antes do layout e calcula as caixas finais.

O contrato v1 é descrito neste documento e no documento espelhado docs/CONTRATO-NSL-NML.md do repositório NSL.

## Teste integrado

A suíte em source/main.nbx cria um documento NML, obtém o ID determinístico do botão, recebe uma Style-IR serializada com uma regra de cor, executa nml_layout_calcular_ir_com_estilos e verifica:

1. a propriedade é associada ao botão correto;
2. a cor permanece na árvore de layout;
3. o rasterizador produz pixels com a cor recebida;
4. uma prioridade fora do intervalo é rejeitada.

O CI NML compila o analisador, gera o executor de testes e executa essa verificação ponta a ponta.
