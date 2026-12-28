# Plano de Testes da Nebula Markup Language (NML)

## 1. Objetivo

Definir e registrar testes de conformidade por fase. Os testes da implementação são escritos e executados no ecossistema Nebula; o status de conclusão de cada fase também é registrado no roadmap oficial.

## 2. Regras

- Cada caso possui identificador estável.
- Testes de aceitação usam arquivos .nml reais.
- Testes negativos verificam código e localização do diagnóstico.
- Testes de parser não dependem de backend gráfico.
- Layout deve ser determinístico.
- Testes web só executam com biblioteca web explicitamente habilitada.
- A suíte não depende de rede.

## 3. Fase 1 — Fundação

### Lexer
LEX-001 palavras-chave e identificadores.
LEX-002 identificadores com hífen e sublinhado.
LEX-003 inteiros, decimais e unidades.
LEX-004 strings e escapes.
LEX-005 comentários.
LEX-006 caractere inválido.
LEX-007 string ou comentário não terminado.
LEX-008 documento acima do limite de 4 MiB.
LEX-009 ponto decimal sem dígitos fracionários.

### Parser
PAR-001 documento mínimo.
PAR-002 metadados.
PAR-003 elemento com bloco.
PAR-004 elemento com valor.
PAR-005 elemento vazio.
PAR-006 tipo opcional.
PAR-007 objeto e expressão desambiguados.
PAR-008 listas aninhadas.
PAR-009 condicionais.
PAR-010 senao sem se.
PAR-011 repetição com e sem índice.
PAR-012 terminador ausente.
PAR-013 raiz duplicada.
PAR-014 conteúdo antes da raiz.
PAR-015 bloco de execução com múltiplas instruções e terminadores.

### Semântica
SEM-001 identificadores duplicados entre irmãos.
SEM-002 identificadores iguais em escopos distintos.
SEM-003 referência válida.
SEM-004 referência inexistente.
SEM-005 referência ambígua.
SEM-006 todas as categorias de tipo declarado.
SEM-007 tipo incompatível.
SEM-008 propriedade duplicada.
SEM-009 propriedade desconhecida.
SEM-010 ciclo de importação.
SEM-011 caminho fora da raiz.
SEM-012 versão incompatível.
SEM-013 escopos aninhados com identificadores repetidos.
SEM-014 referências locais, ancestrais, fora de escopo e membros inexistentes.
SEM-015 precedência e associatividade das expressões.
SEM-016 incompatibilidade de operandos e divisão por zero.
SEM-017 aliases simbólicos de importação e acesso aos membros exportados do módulo.
SEM-018 esquema fechado e elemento não registrado.
SEM-019 esquema extensível e aviso de propriedade desconhecida.
SEM-020 tipo de propriedade definido pelo esquema.
SEM-021 parâmetros obrigatórios, opcionais, extras e tipos de componentes.
IMP-001 importação de arquivo válida.
IMP-002 arquivo importado ausente.
IMP-003 ciclo de importação.
IMP-004 confinamento à raiz autorizada.
IMP-005 importação sem origem ou com origens conflitantes.
AST-001 intervalos de origem, localização e tipos declarado/inferido preservados.

Critério: todos os exemplos normativos são analisados e validados; testes negativos produzem códigos e posições estáveis; AST preserva ordem, origem e tipo declarado/inferido.

## 4. Fase 2 — Motor nativo

### IR e runtime
RUN-001 conversão AST → IR preserva hierarquia e ordem.
RUN-002 IDs determinísticos em pré-ordem, sem duplicidade, com parent_id correto e opcodes normalizados.
RUN-003 arquivo, localização, intervalos, valores e tipos declarado/inferido são preservados.
RUN-004 validador rejeita raiz inválida, tipo de nó desconhecido, opcode inconsistente, forma inválida e relações pai-filho inconsistentes.
RUN-005 consultas encontram nós por ID e propriedades por nome.
RUN-006 resultados semanticamente inválidos não geram IR.
RUN-007 instâncias são criadas com contextos independentes.
RUN-008 ciclo de vida created → prepared → disposed e bloqueio de consultas fora de prepared.
RUN-009 descartar uma instância não altera outra instância.
RUN-010 elementos mantêm identidade, tag e estados created/prepared/disposed independentes por contexto.

A suíte automatizada atual executa RUN-001 a RUN-010. Expansão de componentes, condicionais reativos e reconciliação de coleções permanecem para as etapas correspondentes da Fase 2.

### Signals e reatividade
SIG-001 leitura de Signal registra automaticamente a dependência entre o Signal lido e a propriedade observadora.
SIG-002 Signals exigem ID e nome únicos e ciclo de vida ativo.
SIG-003 propriedades reativas exigem elemento e nome válidos; dependências rejeitam destinos inexistentes e duplicados.
SIG-004 dependências Signal → Signal e Signal → propriedade são registradas.
SIG-005 ciclos no grafo de Signals são rejeitados com diagnóstico estável.
SIG-006 escrita em contexto somente leitura é rejeitada.
SIG-007 criação de contexto reativo exige runtime preparado.
SIG-008 escrita em Signal altera sua versão e invalida dependentes.
SIG-009 Signals derivados recebem o valor propagado e invalidam seus próprios dependentes.
SIG-010 propriedades recebem valor pendente; o valor aplicado permanece estável até o ciclo de atualização.
SIG-011 escrita do mesmo valor não incrementa versão nem gera invalidação.
SIG-012 alterações agrupadas são coalescidas; retornar ao valor aplicado cancela a invalidação pendente.
SIG-013 o ciclo de atualização aplica somente propriedades marcadas como alteradas e informa somente os elementos afetados.
SIG-014 descarte encerra Signals e impede novas escritas.

### Eventos e interações
EVT-001 emissão exige evento nomeado e elemento ativo.
EVT-002 handler exige elemento ativo, evento e Signal de destino válido.
EVT-003 payload do evento pode atualizar Signal por handler.
EVT-004 evento percorre os ancestrais visuais até handlers registrados.
EVT-005 fila preserva ordem FIFO de emissão e é esvaziada após processamento.
EVT-006 ciclo de atualização processa eventos antes de aplicar propriedades pendentes.
EVT-007 descarte encerra handlers e remove eventos pendentes.


### Layout
LAY-GEN-001 mesma entrada produz mesma geometria.
LAY-GEN-002 dp, px e percentual.
LAY-GEN-003 dimensão automática.
LAY-GEN-004 limites mínimo e máximo.
LAY-GEN-005 alinhamento e distribuição.
LAY-GEN-006 overflow de conteúdo e rolagem.
LAY-GEN-007 adaptações responsivas por condições de viewport.

Esses dois casos gerais permanecem fora do critério de aceite da Etapa 2: rolagem efetiva e regras responsivas por breakpoint dependem de capacidades posteriores do runtime e da integração nativa. A Etapa 2 cobre percentuais, limites e geometria determinística no viewport recebido.

### Renderer e backend nativo
GFX-001 fixture NML real é analisada, convertida para IR e disposta em árvore visual.
GFX-002 texto e propriedades de cor/borda são preservados no modelo de renderização.
GFX-003 superfície ARGB32 respeita dimensões, limites e mapeamento lógico/físico.
GFX-004 cores hexadecimais inválidas usam fallback; composição alfa mistura canais sem ponto flutuante.
GFX-005 janela, painel, botão, campo e separador são rasterizados na ordem declarada.
GFX-006 atlas bitmap 5×7 produz glifos distintos para letras, números e pontuação básica.
GFX-007 recursos de imagem registrados são desenhados com escala por vizinho mais próximo.
GFX-008 hit testing seleciona o controle interativo superior na ordem inversa de composição.
GFX-009 eventos de ponteiro e teclado são convertidos em eventos reativos do elemento.
GFX-010 propriedade reativa altera texto/estilo e redesenha somente a região invalidada.
GFX-011 conversão para formatos GOP RGB/BGR gera frame versionado e dimensões/stride corretos.
GFX-012 recursos individuais e contexto gráfico podem ser descartados sem manter buffers ativos.
GFX-013 backend consulta DisplayInfo do ZenithOS e rejeita dimensões da superfície incompatíveis.
GFX-014 lista de pixels Nebula contígua é validada antes da construção do FrameRequest de 40 bytes.
GFX-015 helper nativo constrói FrameRequest v1 com dimensões, stride, formato, ponteiro e contagem exatos.
GFX-016 GraphicsPresent é invocada pelo helper apenas no alvo compilado com __ZENITHOS__; outros hosts retornam Unsupported.
GFX-017 erros de syscall são preservados no resultado de apresentação NML.
GFX-018 polling de eventos do ZenithOS converte PointerDown/Up, PointerMove, KeyDown, Focus, Blur e TextInput para eventos NML.
GFX-019 fila vazia é tratada como ausência de evento, sem bloquear a aplicação; falhas de host geram diagnóstico.
GFX-020 superfície 320×200 e frame direto preservam 64.000 pixels sem concatenação quadrática.
GFX-021 movimento relativo do mouse gera PointerMove com coordenadas limitadas; o adaptador NML preserva o tipo `mover`, executa hit testing e encaminha o evento ao runtime reativo.
GFX-022 espessura de borda é limitada à menor dimensão do elemento, evitando underflow e coordenadas inválidas em superfícies estreitas.

### ZenithOS framebuffer ABI
ZEN-001 inicializa o serviço a partir de BootInfo.framebuffer válido.
ZEN-002 ausência de GOP mantém o boot disponível e não publica o serviço.
ZEN-003 GraphicsPresent exige processo de user space proprietário.
ZEN-004 rejeita tamanho/versão, dimensões, stride, formato e contagem inconsistentes.
ZEN-005 valida cada bloco do buffer do processo e rejeita ponteiros não pertencentes ao processo.
ZEN-006 copia pixels u64 em blocos limitados e reduz os 32 bits inferiores para pixels GOP de 32 bits.
ZEN-007 estatísticas de frames e pixels refletem apresentações concluídas.
ZEN-008 API de user space usa o número de syscall 15.
ZEN-009 DisplayInfo v1 possui 32 bytes e retorna largura, altura, stride e formato GOP.
ZEN-010 GraphicsGetInfo (syscall 16) valida processo e buffer de saída.
ZEN-011 ABI de syscalls atualizado para versão 1.5.
ZEN-012 teste de integração exercita GraphicsGetInfo e GraphicsPresent com buffers de user space.
ZEN-013 InputPoll valida buffer, foco do processo, FIFO, códigos de evento e estado WouldBlock.
ZEN-014 fila de eventos limita capacidade, sequencia eventos e impede consumo por processo sem foco.
ZEN-015 driver PS/2 i8042 normaliza scancodes Set 1 e pacotes de mouse em eventos PointerMove/Down/Up.
ZEN-016 aplicação NML ELF é iniciada no boot QEMU, recebe Enter pela controladora PS/2 virtual, atualiza Signal e apresenta frame reativo.
ZEN-017 syscall GraphicsPresent rejeita FrameRequest inválido e ponteiros de pixels fora do processo proprietário.


Critério: uma aplicação deve ser construída, exibida e atualizada no ambiente nativo com layout determinístico e Signals funcionais, sem gerar ou depender de HTML.

## 5. Fase 3 — Biblioteca e ecossistema

**Status: todos os testes da Fase 3 passaram na CI — 100%.** Run de aceitação: [#52291524230](https://github.com/korczaktech/Nebula-Markup-Language/actions/runs/52291524230).

### Biblioteca padrão
STD-001 catálogo versionado lista os módulos oficiais.
STD-002 registro dos módulos é idempotente e não limpa registros externos.
STD-003 utilitários de texto e escaping HTML.
STD-004 validação e normalização de cores #RGB, #RRGGBB e #RRGGBBAA.
STD-005 resolução de recursos confinada à raiz autorizada.

### Conversão web
WEB-001 conversão sem importar nml.web é rejeitada.
WEB-002 conversão sem declaração explícita de destino HTML é rejeitada.
WEB-003 documento válido gera HTML5 e CSS separados.
WEB-004 hierarquia e ordem dos filhos são preservadas.
WEB-005 expressões e recursos sem equivalência estática são rejeitados.
WEB-006 index.html e nml.css são gravados e verificados no sistema de arquivos.
WEB-007 mesma entrada produz saída determinística.
WEB-008 texto e atributos HTML são escapados.
WEB-009 valores CSS inseguros e caminhos de imagem absolutos/externos/traversal são rejeitados.

### Integração e publicação
INT-001 exemplo completo é convertido e gera os dois artefatos na CI.
INT-002 suíte de regressão das Fases 1 e 2 continua verde.
INT-003 módulos Nebula da biblioteca passam por nebula check.
INT-004 workflow manual prepara artefato compatível com GitHub Pages.
INT-005 documentação e contratos correspondem à implementação.

Critério atendido: funcionamento nativo independente de HTML e geração web somente mediante importação e chamada explícitas.

## 6. Regressão

Toda correção executa lexer, parser, validação semântica, exemplos normativos, testes negativos e suíte da fase afetada. Integração completa é obrigatória antes de release.

## 7. Casos de borda

Arquivo vazio; somente comentários; delimitadores aninhados; strings longas; listas e objetos vazios; profundidade excessiva; importações circulares; referências em escopos irmãos; Signal sem observadores; dependência circular; coleção vazia e reordenada; unidade incompatível; recurso ausente; versão não suportada.

## 8. Fixtures

Separar em validos, invalidos/lexico, invalidos/sintaxe, invalidos/semantica, integracao/nativo e integracao/web. Nenhuma fixture depende de recurso externo não versionado ou rede.


## Corpus de aceitação executado

A suíte da Fase 1 também carrega os exemplos normativos da documentação em `testes/fixtures/normativo_*.nml` e os valida por meio da API de arquivo. O exemplo de importações é validado com as bibliotecas explicitamente registradas no ambiente de teste.

A suíte negativa cobre, entre outros pontos, raiz ausente ou duplicada, conteúdo fora da raiz, identificadores e propriedades duplicados, tipos incompatíveis ou desconhecidos, referências ausentes/ambíguas/fora de escopo, comparações encadeadas, operadores incompatíveis, divisão por zero, escapes inválidos, unidades desconhecidas, caminhos de recursos inseguros, importações ausentes/fora da raiz/cíclicas, bibliotecas e funções não registradas, ciclos de componentes e blocos de execução em handlers.

O workflow instala Nebula pelo instalador oficial e compila o executor de testes da NML. A compilação C11 é exclusivamente o mecanismo de execução do harness de testes, não um backend de produto da NML.

Os testes também verificam esquemas fechados (propriedade desconhecida como erro) e extensíveis (propriedade desconhecida como aviso sem invalidar o documento).

A suíte também valida tipos de propriedades registrados pelo esquema do elemento, rejeitando valores incompatíveis com o contrato do hospedeiro.

A suíte também verifica o modo de esquema fechado (elemento não registrado como erro) e o modo extensível (elementos customizados aceitos).

A validação de componentes também cobre parâmetros obrigatórios, parâmetros extras, compatibilidade de tipos e parâmetros opcionais.

## Verificações explícitas de AST e diagnósticos

- AST-001: o nó raiz cobre o documento inteiro; elementos preservam início/fim em bytes, linha/coluna e os campos de tipo declarado e inferido.
- DIA-001: um terminador ausente na terceira linha produz NML-SYN-007 na linha 3, coluna 1.
- LEX-008: o limite de entrada de 4 MiB produz NML-LEX-008.
- LEX-001/002/004: caractere inválido, texto não terminado e comentário não terminado geram os códigos lexicais correspondentes.
- STR-004: metadado fora da raiz gera NML-STR-004.
- LEX-009: um número terminado em ponto sem dígitos fracionários produz NML-LEX-005.
- STR-008: qualificador de metadado inválido produz NML-STR-008.
- IMP-005: importação sem origem ou alias não simbólico produz NML-IMP-005.
- SEM-017: o alias declarado por `como` permite resolver membros do módulo importado por caminho qualificado.

O executor da Fase 1 roda os casos acima junto com as fixtures normativas e negativas. UTF-8 é recebido pelo leitor como texto Nebula; a suíte não injeta sequências de bytes UTF-8 inválidas por meio de literais de texto.


## 9. Etapa 2 da Fase 2 — Layout

A suíte executável cobre os seguintes casos:

- LAY-001: conversão da IR em árvore visual preserva a hierarquia.
- LAY-002: catálogo visual rejeita tags não registradas.
- LAY-003: viewport com largura, altura ou densidade zero é rejeitado.
- LAY-004: mesma árvore e viewport produzem geometria idêntica.
- LAY-005: fluxos horizontal, vertical e sobreposição preservam a ordem dos filhos.
- LAY-006: px é convertido em dp pela densidade do viewport.
- LAY-007: percentuais respeitam a dimensão de referência e limites mínimo/máximo.
- LAY-008: dimensões automáticas e proporção são resolvidas de forma determinística.
- LAY-009: margem, preenchimento, espaçamento, alinhamento e distribuição produzem coordenadas esperadas.
- LAY-010: alinhamento, distribuição e espaçamento são herdados quando não há valor explícito; deslocamentos locais são preservados.
- LAY-011: propriedades herdáveis são propagadas para descendentes.
- LAY-012: percentuais usam a referência interna do pai quando conhecida e respeitam limites mínimo/máximo.
- LAY-013: unidades desconhecidas são rejeitadas com NML-LAY-007.
- LAY-014: todos os elementos visuais de primeiro nível são preservados.
- LAY-015: preenchimento maior que a caixa produz área de conteúdo zero, sem underflow.
- LAY-016: filhos maiores que o container não provocam underflow no alinhamento sobreposto.
- LAY-017: precisão decimal acima de três casas é rejeitada.
- LAY-018: proporção exige número positivo sem unidade.
- LAY-019: mínimo superior ao máximo produz NML-LAY-011.
- LAY-020: offsets percentuais usam a área interna do elemento pai.
- LAY-021: alinhamento esticado respeita min_height e max_height.
- LAY-022: distribuição centralizada e final posiciona filhos no eixo principal.
- LAY-023: IDs duplicados na árvore visual são rejeitados.
- LAY-024: operações que atingem o limite aritmético produzem NML-LAY-010, sem overflow silencioso.
- LAY-025: viewport acima do limite numérico é rejeitado.
- LAY-026: alinhamento final funciona nos eixos transversais horizontal e vertical.
- LAY-027: esticamento vertical respeita min_width e max_width.
- LAY-028: proporção também calcula altura automática a partir da largura.
- LAY-029: margem, preenchimento e dimensões percentuais usam a referência do pai.
- LAY-030: conversão IR → modelo visual preserva todas as propriedades de layout.

Os casos gerais de rolagem efetiva e breakpoints responsivos permanecem fora do critério da Etapa 2. A etapa entrega o cálculo geométrico determinístico para o viewport recebido, sem implementar a interação de rolagem nem regras responsivas condicionais.

O motor mantém dimensões e coordenadas inteiras em milipontos lógicos. Métricas reais de glifos, rasterização, superfícies e integração com o backend gráfico permanecem na Etapa 4.



## 10. Fase 3 — Biblioteca padrão e ecossistema

### Biblioteca padrão
STD-001 catálogo versionado dos módulos oficiais.
STD-002 registro idempotente sem apagar bibliotecas externas.
STD-003 utilitários de texto e escaping HTML.
STD-004 validação/normalização de #RGB, #RRGGBB e #RRGGBBAA.
STD-005 resolução de recursos confinada à raiz autorizada.

### Conversão web
WEB-001 conversão sem importar nml.web é rejeitada.
WEB-002 conversão sem declaração explícita de destino HTML é rejeitada.
WEB-003 documento válido gera HTML5 e CSS separados.
WEB-004 hierarquia e ordem dos filhos são preservadas.
WEB-005 expressões e recursos sem equivalência estática são rejeitados.
WEB-006 artefatos index.html e nml.css são gravados.
WEB-007 a mesma entrada produz saída determinística.
WEB-008 conteúdo textual e atributos são escapados antes da emissão HTML.
WEB-009 caminhos de imagens absolutos, externos ou com traversal são rejeitados.

### Integração e publicação
INT-001 exemplo completo passa por análise NML e conversão web.
INT-002 módulos Nebula da biblioteca padrão passam por nebula check.
INT-003 executor de integração compila e executa na CI.
INT-004 HTML referencia CSS por caminho relativo para hospedagem estática.
INT-005 documentação lista APIs, mapeamentos, limitações e diagnósticos.
INT-006 a suíte anterior das Fases 1 e 2 continua verde.
