# IR e Runtime Declarativo da NML

## Escopo

Este documento define a implementação da Etapa 1 da Fase 2. A IR e o runtime são implementados integralmente em Nebula no repositório da NML. Nebula e NML continuam sendo linguagens distintas.

Esta etapa materializa documentos NML já analisados e validados em uma árvore intermediária independente da plataforma e cria instâncias isoladas para essa árvore. Não implementa layout, Signals, eventos, controles visuais, renderização, HTML ou integração gráfica com ZenithOS.

## Representação intermediária

Cada NmlIRNode contém:

- id: identidade numérica determinística, iniciada em 1;
- parent_id: identidade do nó pai, ou zero na raiz;
- kind: categoria do nó preservada da AST;
- opcode: operação normalizada da IR, distinta da categoria sintática de origem;
- name, value, declared_type e inferred_type;
- source_file, line, column, end_line e end_column;
- start e finish, intervalos de origem em bytes;
- children, lista ordenada de nós filhos.

A conversão percorre a AST em pré-ordem. IDs são sequenciais e determinísticos para uma mesma AST. A ordem dos filhos é preservada. Cada categoria recebe um opcode próprio: document_root, create_element, set_property, document_metadata, child_scope, object_value, list_value, constant, symbol_value, resolve_reference, evaluate_expression, instruction_block, binary_operation, unary_operation, identifier_value, member_access, registered_call, grouped_expression, conditional_block, else_branch ou iterate_collection. O validador confirma a correspondência entre kind e opcode. Nenhum campo depende de DOM, HTML, CSS, janela ou API de uma plataforma.

## Conversão e validação

API de alto nível: nml_ir_compilar_resultado(resultado: NmlResult).

A API rejeita resultados semânticos inválidos e preserva seus diagnósticos. Em caso de sucesso, converte a raiz AST para IR e valida o resultado.

API de baixo nível: nml_ir_compilar(ast: NmlNode). Deve receber uma AST com raiz document previamente validada pelo chamador.

A validação estrutural verifica:

1. raiz document e parent_id zero;
2. tipos de nó conhecidos;
3. identidade não nula e única;
4. relação pai-filho consistente;
5. quantidade de filhos compatível com o tipo do nó;
6. localização e intervalos de origem coerentes;
7. profundidade máxima de 512;
8. máximo de 250000 nós.

Os códigos de diagnóstico NML-IR-001 a NML-IR-006 são definidos em Diagnosticos-e-Validacao-NML.md.

## Árvore e propriedades

nml_ir_buscar_no(raiz, id) procura um nó por identidade.

nml_ir_buscar_propriedade(raiz, id_elemento, nome) procura uma propriedade declarada diretamente no bloco de conteúdo de um elemento ou objeto.

A IR mantém os nós de propriedade e seus valores como nós separados. Isso preserva a origem, a ordem e a categoria de cada valor.

## Instâncias do runtime

NmlRuntimeInstance contém context_id, generation, lifecycle, source_file, node_count, root e um registro independente dos elementos da árvore. Cada NmlRuntimeElement contém id, parent_id, name, tag e lifecycle.

Cada chamada de nml_runtime_criar(documento, identificador_contexto) cria um valor de instância independente, valida novamente a árvore, confere a contagem de nós declarada e coleta os elementos com estado created.

Ciclo de vida inicial:

- created: instância e elementos criados, ainda não preparados para consultas;
- prepared: árvore disponível para consultas de nós e propriedades; todos os elementos passam a prepared;
- disposed: raiz liberada, contagem zerada e consultas à árvore bloqueadas; o registro de elementos permanece com estado disposed para inspeção do ciclo de vida.

Transições suportadas:

- created → prepared;
- created → disposed;
- prepared → disposed.

Preparar uma instância fora de created produz NML-RT-002. Descartar uma instância já descartada é idempotente. Descartar uma instância não altera outra instância.

APIs públicas:

- nml_runtime_criar;
- nml_runtime_preparar;
- nml_runtime_descartar;
- nml_runtime_buscar_no;
- nml_runtime_buscar_propriedade;
- nml_runtime_contar_nos;
- nml_runtime_buscar_elemento;
- nml_runtime_contar_elementos.

O identificador de contexto é fornecido pelo hospedeiro e deve ser único no escopo em que as instâncias forem gerenciadas.

## Testes de aceitação

A suíte automatizada cobre conversão AST → IR, IDs determinísticos, parent_id, contagem, tipos declarados/inferidos, preservação de valores, busca por identidade, consulta de propriedades, rejeição de resultado semanticamente inválido, validação de raiz e relação pai-filho, criação de contextos distintos, ciclo de vida individual dos elementos e isolamento durante descarte.

## Limites deliberados desta etapa

Não são avaliados nem executados:

- expressões e handlers;
- Signals e dependências reativas;
- eventos e interações;
- condicionais reativos e reconciliação de listas;
- layout, medidas e geometria;
- carregamento e renderização de recursos gráficos;
- integração com ZenithOS.

Essas entregas pertencem às etapas seguintes da Fase 2.
