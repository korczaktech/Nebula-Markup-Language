# Arquitetura Técnica da Nebula Markup Language (NML)

## 1. Princípio

NML é a linguagem de marcação. Nebula é a linguagem de programação. São linguagens diferentes e seus repositórios não devem ser confundidos. A implementação de NML será escrita integralmente em Nebula; este documento descreve responsabilidades da implementação NML, não a gramática da linguagem Nebula.

## 2. Camadas

1. Leitor de fonte: texto UTF-8 fornecido pelo runtime Nebula, arquivos, offsets e localização.
2. Lexer: tokens, comentários, literais e localização.
3. Parser: gramática NML, AST e diagnóstico sintático fail-fast.
4. AST: nós, valores, expressões, origem e hierarquia.
5. Validador semântico: escopos, tipos, propriedades e referências.
6. Resolvedor: importações, bibliotecas, componentes e recursos.
7. IR: representação intermediária independente da plataforma.
8. Runtime: estados, Signals, eventos, controles e ciclo de vida.
9. Layout: restrições, medidas e geometria determinística.
10. Backend nativo: integração com APIs da plataforma, inicialmente ZenithOS.
11. Biblioteca padrão: catálogo e módulos opcionais de texto, cores e recursos.\n12. Biblioteca web: conversão opcional de estrutura NML validada para HTML5/CSS estáticos.
13. Diagnósticos: códigos, severidade, localização e mensagens.

## 3. Pipeline

~~~text
Fonte .nml
  -> Leitor UTF-8
  -> Lexer
  -> Parser
  -> AST
  -> Validação semântica
  -> Resolução de dependências
  -> IR
  -> Runtime declarativo
  -> Motor de layout
  -> Backend nativo
~~~

Fluxo web opcional:

~~~text
IR validada
  -> Importação explícita de nml.web
  -> Chamada explícita do conversor
  -> HTML5 + CSS
  -> Artefatos estáticos
~~~

## 4. Contratos

- IR é uma árvore tipada independente da plataforma, com opcode normalizado, identidade determinística, relação pai-filho e origem preservada.
- Conversão para IR só ocorre após validação semântica bem-sucedida quando usada pela API de alto nível.
- Runtime recebe IR validada e cria instâncias isoladas; não reinterpreta a fonte NML.
- Ciclo de vida inicial da instância e de cada elemento: created → prepared → disposed.
- Descarte limpa a raiz e a contagem da instância, sem alterar outras instâncias.
- Nesta etapa, preparar uma instância não executa handlers, Signals, layout ou renderização.

- Lexer não resolve nomes.
- Parser não consulta plataforma.
- Parser reporta o primeiro erro sintático fatal nesta versão; recuperação multipla de erros fica fora do contrato da Fase 1 atual.
- AST preserva origem e não depende de backend.
- Validador não renderiza.
- Resolvedor não executa handlers.
- IR não contém HTML, DOM ou objetos de janela específicos.
- Runtime não reinterpreta fonte.
- Layout recebe propriedades validadas.
- Backend nativo não altera semântica NML.
- Conversor web é opcional e não é chamado implicitamente.

## 5. Organização lógica

Responsabilidades sugeridas: fonte, lexico, sintatico, arvore, validacao, modulos, ir, reatividade, eventos, layout, recursos, backend_nativo, biblioteca_web, diagnosticos e testes.

Esses nomes são agrupamentos conceituais. A organização física deve respeitar a sintaxe e as convenções reais da linguagem Nebula, sem presumir que nomes de módulos NML sejam palavras-chave Nebula.

## 6. Memória e desempenho

Priorizar previsibilidade antes de micro-otimização. Manter intervalos de origem nos tokens e nós. Evitar cópias de texto quando o modelo de memória Nebula permitir. Liberar AST após IR quando não for necessária. Cachear importações por caminho canônico e versão. Atualizar somente subárvores reativas invalidadas quando seguro.

Limites configuráveis devem existir para tamanho de arquivo, quantidade de nós, profundidade, expansão de componentes e orçamento de avaliação. Esses limites não fazem parte da sintaxe.

## 7. Segurança

Confinar caminhos de importação e recursos às raízes autorizadas. Rejeitar escape de diretório após normalização. Limitar profundidade do parser e expansão. Limitar custo de expressões. Não executar strings como código. Exigir autorização explícita para integração externa. Redigir dados sensíveis dos diagnósticos.

## 8. Fases de implementação

### Fase 1 — Fundação (33,33%)
Lexer, parser, AST, gramática, estrutura, validação, diagnósticos, testes e integração com Nebula. Critério: interpretar e validar documentos conforme a especificação.

### Fase 2 — Motor nativo (33,33%)
IR executável, runtime, controles, layout, Signals, eventos, ciclo de vida e ZenithOS. Critério: criar e atualizar interfaces nativas sem HTML.

### Fase 3 — Biblioteca e ecossistema (33,34%)
Biblioteca padrão, conversão web explícita, HTML5/CSS, artefatos estáticos, GitHub Pages, testes de integração e estabilização. Critério: funcionamento nativo e geração web mediante chamada explícita.

## 9. Proibições arquiteturais

Não misturar compilador ou gramática de Nebula com parser NML. Não tornar HTML dependência do núcleo. Não exigir backend web para renderização nativa. Não introduzir implementação da NML em outra linguagem de programação.
