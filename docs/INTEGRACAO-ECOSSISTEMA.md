# Integração do ecossistema Nebula

A integração de projeto com Nebula e NSL segue o contrato central em [INTEGRACAO-NEBULA-NML-NSL](https://github.com/korczaktech/Nebula/blob/main/docs/INTEGRACAO-NEBULA-NML-NSL.md).

## Papel da NML

A NML é a autoridade sobre a estrutura declarativa, identidade dos elementos, árvore visual, layout determinístico, Signals, eventos e ciclo de vida. A NML não interpreta arquivos NSL: recebe Style-IR serializada e validada.

## Identidade e exportação de elementos

A IR NML atribui IDs determinísticos em percurso pré-ordem da AST. O CLI nativo mantém a mesma ordem ao exportar bindings:
- `nml elements arquivo.nml`: imprime `NML-ELEMENT|id|tag|name`;
- `nml check arquivo.nml`: valida sintaxe, semântica e imports do documento;
- `nml style-check arquivo.nml arquivo.nslir`: valida a Style-IR e exige que cada `element_id` aponte para um elemento existente no documento.

O CLI é gerado com `bash tools/build-cli.sh`, usando o compilador Nebula e o backend C11. O build integrado deve usar o executável nativo, não executar a análise recursiva pelo interpretador.

## Style-IR

O leitor atual aceita Style-IR v1 e v2. O formato textual e as tabelas especializadas são definidos em [Contrato-NSL](../Contrato-NSL.md) e no contrato mantido pelo NSL. Novos builds integrados devem solicitar v2. A NML valida o documento completo antes de aplicar propriedades e mantém o layout e renderer próprios.

## Limite de escopo

Esta etapa estabelece os contratos e a compilação coordenada. Conectar execução Nebula, Signals, eventos e atualizações visuais em um runtime único pertence à Etapa 2.
