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
