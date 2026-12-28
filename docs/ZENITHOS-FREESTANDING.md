# Integração freestanding com ZenithOS

O pacote `.nmlapp` é produzido no host. O ZenithOS não precisa executar o compilador NSL nem o compilador Nebula: a compilação já entrega a Style-IR v2 combinada em `app.nslir`.

## Build no host

```sh
nml build projeto.nsl - build/app.nmlapp - 1280 800 paisagem 1000
mkdir -p build/zenith-app
tar -xzf build/app.nmlapp -C build/zenith-app
```

Copie para o filesystem/initrd do ZenithOS:
- `app.nml`: árvore de interface;
- `app.nslir`: estilos resolvidos e vinculados aos IDs NML;
- os recursos externos referenciados pelo documento, quando existirem.

O manifesto `project.nsl`, os arquivos visuais NSL e os módulos importados também ficam no pacote para auditoria e rebuild. Eles não precisam ser interpretados no dispositivo se a Style-IR já foi gerada.

## Contrato do runtime

O processo NML do ZenithOS deve carregar o runtime NML e chamar:

```nbx
nml_zenithos_renderizar_arquivo(
    "/apps/demo/app.nml",
    "/apps/demo/app.nslir"
);
```

A função renderiza a árvore raiz do documento no framebuffer atual. Ela obtém as dimensões por `graphics_info`, analisa o documento, aplica a Style-IR v2, calcula o layout, rasteriza a superfície e apresenta o frame pelo backend `zenith_graphics`. Como a análise usa `.` como raiz de resolução, o processo deve iniciar com o diretório de trabalho apontando para `/apps/demo` para resolver imports relativos.

Nebula e NSL não são dependências de execução do pacote.

## Limites atuais

A função `nml_zenithos_renderizar_arquivo` comprova uma renderização estática no framebuffer. O módulo `nml_integrated_runtime` já fornece `nml_integrated_frame`, que coordena Signals/eventos, Style-IR v2, layout reativo e rasterização por frame na superfície CPU; a demonstração `source/integrated_demo.nbx` valida esse ciclo fora do ZenithOS. Essa API ainda não foi conectada ao processo gráfico freestanding. Ainda não fornece:
- expansão de componentes importados em nós visuais;
- event loop de janela e entrada de teclado/mouse;
- atualização contínua de estados NSL no processo ZenithOS, embora o ciclo integrado já exista na API NML;
- ABI/IPC entre a lógica Nebula compilada e os eventos da interface;
- carregador nativo de `.nmlapp` dentro do kernel (o pacote deve ser extraído para o filesystem/initrd pelo processo de build do OS).

Esses pontos pertencem ao runtime interativo do ZenithOS; não devem ser confundidos com a compilação independente NML+NSL, que já produz a Style-IR e o pacote.
