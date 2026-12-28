# Changelog NML

## 1.0.0 — 2026-12-28

Primeira versão da biblioteca padrão e do ecossistema web opcional.

- Catálogo versionado e registro idempotente dos módulos oficiais.
- Módulos de texto, cores e resolução segura de recursos.
- Conversão estática explícita para HTML5 e CSS.
- Escaping de texto/atributos, validação de valores CSS e rejeição de caminhos de imagem inseguros.
- Geração de `index.html` e `nml.css`.
- Exemplo de site e workflow manual para GitHub Pages.
- Testes automatizados de integração, determinismo, segurança e geração de artefatos.
- Preservação do pipeline nativo sem dependência de HTML.

A conversão web não executa Signals, handlers, condicionais, loops, animações ou expressões dinâmicas.

## Distribuição nativa NML + NSL

- Adicionado workflow de release Linux x86_64 que compila os fontes NML e NSL em executáveis nativos e os empacota juntos.
- Adicionado instalador com atualização, remoção e validação SHA-256.
- Adicionada CI de distribuição que testa execução isolada das CLIs e a validação de Style-IR NSL pela NML.

Limite: a CLI distribuída cobre validação, enumeração de elementos e compatibilidade de Style-IR. O empacotador de aplicações finais e o adaptador gráfico host para renderização fora do ZenithOS ainda não estão implementados.
