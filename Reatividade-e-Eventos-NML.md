# Reatividade, Signals e Eventos da NML

## Escopo

Este documento especifica a Etapa 3 da Fase 2: Signals, estados reativos, dependências, atualização incremental, eventos, handlers, ciclo de atualização e ciclo de vida. A implementação está em Nebula, em `source/main.nbx`.

A camada depende de uma instância NML preparada, mas não depende de renderer, HTML, CSS, DOM, navegador, superfícies gráficas ou ZenithOS. A Etapa 4 consumirá o estado atualizado para apresentar a interface.

## Contexto reativo

`NmlReactiveContext` é criado a partir de uma `NmlRuntimeInstance` no estado `prepared`. O contexto possui identidade própria, geração, ciclo de vida e listas isoladas de Signals, dependências, propriedades, handlers, eventos e elementos invalidados.

Contextos de runtime diferentes produzem contextos reativos independentes. O modo somente leitura impede a criação ou alteração de estado, dependências, handlers e eventos.

## Signals e estados

Cada `NmlReactiveSignal` contém:

- `id`: identidade numérica única no contexto;
- `name`: nome único no contexto;
- `value`: representação textual do valor atual;
- `version`: versão incrementada somente quando o valor muda;
- `lifecycle`: estado ativo ou descartado.

O valor textual mantém o runtime independente de backend e permite que o hospedeiro serialize valores NML. A tipagem declarada e inferida continua preservada na IR; esta camada não substitui o sistema de tipos da Fase 1.

## Dependências

Uma leitura observadora por `nml_reactive_sinal_ler(contexto, signal_id, elemento_id, propriedade)` registra automaticamente a dependência entre o Signal lido e a propriedade observadora. A leitura simples, sem observador, apenas retorna valor e versão. A API de baixo nível `nml_reactive_dependencia_adicionar` também permite declarar dependências explicitamente.

Uma dependência possui uma origem Signal e um único destino:

1. outro Signal, formando uma cadeia reativa; ou
2. uma propriedade registrada em um elemento visual.

O grafo Signal → Signal é verificado antes de cada inserção. A criação de uma aresta que formaria ciclo é rejeitada com `NML-SIG-004`. Dependências para Signals ou propriedades inexistentes e dependências duplicadas também são rejeitadas.

Quando um Signal muda, os destinos são invalidados recursivamente. Signals derivados recebem o novo valor e incrementam sua versão somente se houver diferença real. Propriedades recebem um valor pendente, sem alterar imediatamente o valor aplicado.

## Atualização incremental e agrupamento

Cada propriedade reativa mantém:

- valor aplicado;
- valor pendente;
- versão;
- indicador `dirty`.

Múltiplas escritas antes do ciclo são agrupadas. O valor mais recente substitui o pendente. Se o valor final voltar a ser igual ao valor aplicado, a invalidação é cancelada.

`nml_reactive_atualizar` executa o ciclo controlado:

1. processa a fila de eventos em ordem de emissão;
2. aplica handlers e propaga as alterações de Signals;
3. aplica somente propriedades marcadas como alteradas;
4. incrementa a versão das propriedades efetivamente atualizadas;
5. publica a lista de elementos atualizados;
6. limpa as listas de invalidação e avança a geração.

A camada informa os elementos que precisam ser atualizados. Não executa desenho, rasterização ou atualização de pixels.

## Eventos e interações

Um evento contém sequência, elemento de origem, nome, payload e estado de fila. A emissão exige um elemento ativo e um nome de evento não vazio. A fila possui limite de 4096 eventos pendentes.

Um handler é registrado para um elemento e nome de evento. As ações suportadas nesta etapa são:

- `definir_sinal`: define o valor configurado no handler;
- `usar_payload`: define o Signal com o payload recebido.

O evento é encaminhado primeiro ao elemento de origem e depois aos ancestrais visuais, permitindo handlers no próprio controle ou em containers superiores. A relação pai dos elementos do runtime aponta para o ancestral visual mais próximo, ignorando nós estruturais intermediários da IR.

O processamento consome a fila em ordem FIFO. A atualização de Signals feita pelos handlers entra no mesmo ciclo incremental.

## Ciclo de vida

O contexto reativo nasce ativo e pode ser descartado. O descarte:

- marca todos os Signals como descartados;
- encerra handlers;
- remove dependências e eventos pendentes;
- limpa filas de invalidação;
- bloqueia escritas e ciclos de atualização posteriores.

O descarte repetido é idempotente. A instância de runtime original permanece sob o controle de seu próprio ciclo de vida.

## Diagnósticos

- `NML-SIG-001`: contexto reativo exige runtime preparado.
- `NML-SIG-002`: Signal inexistente, inativo ou identidade/nome inválidos.
- `NML-SIG-003`: propriedade ou dependência inválida.
- `NML-SIG-004`: dependência circular.
- `NML-SIG-005`: escrita ou mutação bloqueada em contexto somente leitura.
- `NML-SIG-006`: contexto encerrado.
- `NML-EVT-001`: evento inválido ou fila excedida.
- `NML-EVT-002`: handler inválido.
- `NML-EVT-003`: ação ou Signal de destino inválido.
- `NML-EVT-004`: tentativa de processar eventos em contexto encerrado.

## APIs públicas

- `nml_reactive_contexto_criar`
- `nml_reactive_sinal_criar`
- `nml_reactive_sinal_ler`
- `nml_reactive_sinal_definir`
- `nml_reactive_buscar_sinal`
- `nml_reactive_propriedade_registrar`
- `nml_reactive_buscar_propriedade`
- `nml_reactive_dependencia_adicionar`
- `nml_reactive_definir_somente_leitura`
- `nml_reactive_handler_registrar`
- `nml_reactive_evento_emitir`
- `nml_reactive_eventos_processar`
- `nml_reactive_atualizar`
- `nml_reactive_descartar`

## Testes de aceitação

A suíte da Etapa 3 verifica criação do contexto, identidade dos Signals, registro de propriedades, dependências Signal → Signal e Signal → propriedade, rejeição de ciclos, propagação de valores, atualização incremental, detecção de escrita idêntica, coalescência de alterações, modo somente leitura, handlers, payload, propagação por ancestrais, ordem FIFO, processamento da fila, atualização somente dos elementos afetados e descarte.

O workflow instala Nebula pelo instalador oficial, executa `nebula check`, gera o executor com Nebula e usa C11 exclusivamente como harness de testes. A execução de aceitação terminou com `NML_TESTES_OK`.

## Limites deliberados

Não pertencem a esta etapa: renderer, desenho de formas, métricas de fontes, rasterização, superfícies, integração gráfica com ZenithOS, input de hardware ou apresentação visual. Essas entregas permanecem na Etapa 4.
