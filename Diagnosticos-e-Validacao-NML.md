# Diagnósticos e Validação da Nebula Markup Language (NML)

## 1. Formato

Cada diagnóstico possui código estável, severidade, fase, mensagem, arquivo, linha e coluna inicial, intervalo final opcional, nota e sugestão opcionais.

Formato textual recomendado:

~~~text
arquivo.nml:12:5: erro NML-SYN-001: esperado terminador após declaração
~~~

Códigos não mudam com idioma ou texto da mensagem.

## 2. Prefixos

- NML-LEX: análise léxica.
- NML-SYN: análise sintática.
- NML-STR: estrutura.
- NML-SEM: semântica.
- NML-TYP: tipos.
- NML-REF: referências.
- NML-IMP: importações.
- NML-RES: recursos.
- NML-REA: reatividade.
- NML-LAY: layout.
- NML-PLT: plataforma.
- NML-WEB: conversão web.
- NML-RUN: execução e compatibilidade de versão.
- NML-IR: representação intermediária e integridade estrutural.
- NML-RT: ciclo de vida das instâncias do runtime.

## 3. Léxico

| Código | Severidade | Condição |
|---|---|---|
| NML-LEX-001 | erro | caractere inválido |
| NML-LEX-002 | erro | string não terminada |
| NML-LEX-003 | erro | escape inválido |
| NML-LEX-004 | erro | comentário de bloco não terminado |
| NML-LEX-005 | erro | número malformado |
| NML-LEX-006 | erro | unidade desconhecida |
| NML-LEX-008 | erro | documento excede o limite de 4 MiB |

## 4. Sintaxe e estrutura

| Código | Severidade | Condição |
|---|---|---|
| NML-SYN-001 | erro | terminador ou delimitador ausente |
| NML-SYN-002 | erro | declaração de elemento malformada |
| NML-SYN-003 | erro | identificador ausente |
| NML-SYN-004 | erro | tipo em posição inválida |
| NML-SYN-005 | erro | expressão vazia ou incompleta |
| NML-SYN-006 | erro | fechamento de parâmetros ausente |
| NML-SYN-007 | erro | terminador obrigatório ausente |
| NML-SYN-008 | erro | fechamento de bloco ausente |
| NML-SYN-009 | erro | separador de declaração ausente |
| NML-STR-001 | erro | declaração cardinal ausente |
| NML-STR-002 | erro | raiz duplicada |
| NML-STR-003 | erro | conteúdo antes da raiz |
| NML-STR-004 | erro | metadado fora da raiz |
| NML-STR-005 | erro | senao sem se associado |
| NML-STR-006 | erro | metadado raiz duplicado |
| NML-STR-007 | erro | limite de nós da AST excedido |
| NML-STR-008 | erro | qualificador de metadado inválido |

## 5. Semântica, tipos e referências

| Código | Severidade | Condição |
|---|---|---|
| NML-SEM-001 | erro | identificador duplicado no escopo |
| NML-SEM-002 | erro | elemento não registrado em esquema fechado |
| NML-SEM-003 | erro | propriedade duplicada |
| NML-SEM-004 | erro | propriedade desconhecida em esquema fechado |
| NML-SEM-005 | erro | propriedade incompatível |
| NML-SEM-006 | erro | componente não registrado ou identificador de componente ambíguo |
| NML-SEM-007 | erro | ciclo de instanciação de componentes |
| NML-SEM-008 | aviso | propriedade não declarada em esquema extensível |
| NML-SEM-009 | erro | parâmetro obrigatório de componente ausente |
| NML-SEM-010 | erro | parâmetro extra não declarado pelo componente |
| NML-SEM-011 | erro | tipo incompatível de parâmetro de componente |
| NML-TYP-001 | erro | tipo declarado incompatível com conteúdo |
| NML-TYP-002 | erro | operação entre tipos incompatíveis |
| NML-TYP-003 | erro | valor fora do intervalo |
| NML-TYP-004 | erro | conversão implícita não permitida |
| NML-TYP-005 | erro | tipo declarado desconhecido |
| NML-REF-001 | erro | referência não resolvida |
| NML-REF-002 | erro | referência ambígua |
| NML-REF-003 | erro | referência fora do escopo |
| NML-REF-004 | erro | membro inexistente |

## 6. Importações e recursos

| Código | Severidade | Condição |
|---|---|---|
| NML-IMP-001 | erro | arquivo importado ausente |
| NML-IMP-002 | erro | ciclo de importação |
| NML-IMP-003 | erro | caminho fora da raiz permitida |
| NML-IMP-004 | erro | biblioteca não registrada |
| NML-IMP-005 | erro | declaração de importação inválida ou sem origem única |
| NML-RES-001 | erro | caminho de recurso absoluto, inválido ou inseguro |
| NML-RES-002 | erro | formato de recurso inválido |
| NML-RES-003 | erro | caminho fora da raiz permitida |
| NML-RES-004 | aviso | recurso opcional não utilizado |

## 7. Reatividade, layout e plataforma

| Código | Severidade | Condição |
|---|---|---|
| NML-REA-001 | erro | escrita em Signal em contexto somente leitura |
| NML-REA-002 | erro | dependência reativa circular |
| NML-REA-003 | erro | estado fora do ciclo de vida |
| NML-LAY-001 | erro | unidade incompatível |
| NML-LAY-002 | erro | restrições contraditórias |
| NML-LAY-003 | aviso | conteúdo excede área disponível |
| NML-PLT-001 | erro | backend sem recurso obrigatório |
| NML-PLT-002 | aviso | suporte parcial |
| NML-PLT-003 | erro | componente nativo não registrado |

## 8. Web e runtime

| Código | Severidade | Condição |
|---|---|---|
| NML-WEB-001 | erro | biblioteca web não importada |
| NML-WEB-002 | erro | destino não suportado |
| NML-WEB-003 | aviso | recurso sem equivalência web |
| NML-WEB-004 | erro | caminho de saída inválido |
| NML-RUN-001 | erro | falha de avaliação |
| NML-RUN-002 | erro | divisão por zero |
| NML-RUN-003 | erro | orçamento de execução excedido |
| NML-RUN-004 | erro | função não registrada |
| NML-RUN-005 | erro | handler falhou |
| NML-RUN-006 | erro | versão incompatível |
| NML-RUN-007 | erro | expansão de componente falhou |

## 9. IR e runtime

| Código | Severidade | Condição |
|---|---|---|
| NML-IR-001 | erro | raiz AST/IR incompatível com documento |
| NML-IR-002 | erro | tipo de nó desconhecido |
| NML-IR-003 | erro | identidade nula ou duplicada |
| NML-IR-004 | erro | relação pai-filho inconsistente |
| NML-IR-005 | erro | forma do nó, origem ou contagem estrutural inválida |
| NML-IR-006 | erro | limite de profundidade ou quantidade de nós excedido |
| NML-RT-001 | erro | identificador de contexto inválido |
| NML-RT-002 | erro | transição de ciclo de vida inválida |

## 10. Recuperação

Nesta versão, o parser é fail-fast: registra o primeiro erro sintático fatal e interrompe a análise do documento. Não produz uma sequência de diagnósticos sintáticos nem recupera nós inválidos. A recuperação multipla poderá ser adicionada sem alterar os códigos estáveis já publicados.

## 11. Severidade e segurança

Erros impedem execução ou geração de artefatos. Avisos permitem continuar. Modo estrito pode elevar avisos selecionados a erros sem alterar seus códigos. Diagnósticos não incluem segredos, tokens ou conteúdo sensível.


## Reatividade e eventos

| Código | Significado |
|---|---|
| NML-SIG-001 | Contexto reativo exige instância de runtime preparada. |
| NML-SIG-002 | Signal inexistente, inativo ou com identidade/nome inválidos. |
| NML-SIG-003 | Propriedade observada ou dependência inválida, inexistente ou duplicada. |
| NML-SIG-004 | Dependência circular entre Signals. |
| NML-SIG-005 | Mutação bloqueada em contexto somente leitura. |
| NML-SIG-006 | Operação sobre contexto reativo encerrado. |
| NML-EVT-001 | Evento inválido ou fila de eventos acima do limite. |
| NML-EVT-002 | Handler inválido ou associado a elemento indisponível. |
| NML-EVT-003 | Ação ou Signal de destino inválido no handler. |
| NML-EVT-004 | Tentativa de processar eventos em contexto encerrado. |

Os diagnósticos de reatividade pertencem à fase `reactivity`. O código de evento identifica a operação rejeitada; a mensagem descreve o contexto específico.
