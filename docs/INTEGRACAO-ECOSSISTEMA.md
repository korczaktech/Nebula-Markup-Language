# Integração do ecossistema Nebula

A integração de projeto com Nebula e NSL segue o contrato central em [INTEGRACAO-NEBULA-NML-NSL](https://github.com/korczaktech/Nebula/blob/main/docs/INTEGRACAO-NEBULA-NML-NSL.md).

## Papel da NML

A NML é a autoridade sobre a estrutura declarativa, identidade dos elementos, árvore visual, layout determinístico, Signals, eventos e ciclo de vida. A NML não interpreta arquivos NSL: recebe Style-IR serializada e validada.

## Contrato de identidade

- Cada elemento da NML IR expõe um ID inteiro não nulo e único dentro do documento.
- O ID permanece estável durante a compilação do documento e é a chave de associação de estilo.
- A tag e a referência são metadados diagnósticos; não substituem o ID.
- A integração rejeita IDs duplicados e estilos cujo element_id não existe.
- Elementos sem estilo continuam válidos.

## Style-IR

O leitor atual aceita Style-IR v1 e v2. O formato textual e as tabelas especializadas são definidos em [Contrato-NSL](../Contrato-NSL.md) e no contrato mantido pelo NSL. Novos builds integrados devem solicitar v2. A NML valida o documento completo antes de aplicar propriedades e mantém o layout e renderer próprios.

## Limite de escopo

Esta etapa estabelece os contratos e a compilação coordenada. Conectar execução Nebula, Signals, eventos e atualizações visuais em um runtime único pertence à Etapa 2.
