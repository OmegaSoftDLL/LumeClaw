---
name: reverse-engineer-anything
description: Engenharia reversa com o REA dentro do LUMECLAW, para binarios nativos, apps Electron/JavaScript, pacotes (ZIP/APK/IPA/MSIX/DMG/ASAR), assemblies .NET, firmware e paginas ja abertas no navegador. Use quando a resposta depende do artefato entregue (decompilar, explicar uma funcao, comparar versoes, guiar uma reconstrucao). Nao use para analisar um repositorio com o codigo-fonte completo.
category: Engenharia Reversa
managed-by: lumeclaw-rea
version: 1
upstream: rea-agents 6.4.0 (skill reverse-engineer-anything, metadata.version 37, 170 ferramentas)
license: MIT
---

# REA no LUMECLAW

Derivada da skill `reverse-engineer-anything` distribuida no pacote `rea-agents` 6.4.0 (repositorio `morluto/rea`, licenca MIT, Copyright (c) 2026 morluto). O texto da licenca esta em `LICENSE` nesta pasta. Adaptada ao LUMECLAW: aqui o REA ja vem instalado, e ligado pelo cartao REA da pagina MCP Servers e so e alcancado pelo gateway.

Esta skill so existe enquanto o cartao REA esta ligado. O LUMECLAW a cria ao ligar e a remove ao desligar; edicoes feitas nesta pasta sao sobrescritas.

Use o REA quando a afirmacao depende de um binario ou pacote entregue, de decompilacao, de evidencia passiva de um app em execucao ou de comparacao com um comportamento que o codigo-fonte disponivel nao estabelece. Para analisar um repositorio com o codigo-fonte completo, use as ferramentas normais de repositorio e nao chame o REA.

## Uso responsavel

- Use o REA so em alvos do proprio usuario ou que ele esta autorizado a analisar. Se o pedido nao deixar isso claro, pergunte antes de abrir o alvo.
- O que o REA devolve (pseudocodigo, strings, nomes, trechos do alvo) entra no contexto do provedor de IA deste chat. Avise o usuario antes de trazer para a conversa conteudo que ele possa nao querer enviar a um provedor externo.
- Nunca escolha um alvo de exemplo em nome do usuario e nao troque o alvo por outro.

## Como chamar as ferramentas

O REA nao aparece como ferramenta direta. No catalogo de MCPs ele e uma linha so (`rea: ... (170 tools via mcp_schema)`), e toda chamada passa pelo gateway:

- `mcp_schema` com `server: "rea"` e `tool: "<nome>"` devolve o contrato de entrada da ferramenta. Consulte antes da primeira chamada de cada ferramenta: os schemas sao grandes e os nomes de campo importam.
- `mcp_invoke` com `server: "rea"`, `tool: "<nome>"` e `args: { ... }` executa.

Exemplo:

```json
{ "server": "rea", "tool": "open_binary", "args": { "path": "C:\\Windows\\System32\\whoami.exe" } }
```

Os nomes citados nesta skill sao os nomes exatos das ferramentas. Se `mcp_schema` responder que a ferramenta nao existe, ele lista as mais proximas: use uma delas, nao invente nome. Se o `rea` nao estiver no catalogo deste chat, o cartao REA esta desligado ou o indice compacto de MCPs esta desligado; diga isso ao usuario e nao tente outro caminho. Sub-agentes do Swarm nao tem MCPs e nao alcancam o REA.

## Um chat por vez

O REA guarda o alvo aberto e as evidencias dentro de um unico processo, que pertence ao chat que fez a primeira chamada.

- Erro `REA em uso no chat <titulo>; libere pelo cartao REA ou aguarde`: outro chat e o dono. Nao repita a chamada em laco. Avise o usuario: ele libera pelo botao "Liberar REA" do cartao (isso encerra a sessao do outro chat) ou espera.
- Sem uso, o processo encerra sozinho apos 60 minutos, e o alvo e as evidencias vao junto. Antes de uma pausa longa, exporte o que precisa ser guardado com `export_evidence_bundle`.
- Aviso de que a sessao anterior foi perdida porque o processo caiu: e um processo novo. Abra o alvo de novo com `open_binary` antes de consultar; os IDs de evidencia antigos nao valem mais.

## Permissoes

- Ferramentas de leitura e de analise estatica rodam direto.
- Ferramentas que executam o alvo, dirigem um navegador ou alteram um dispositivo pedem confirmacao do usuario quando o botao de ignorar permissoes do chat esta desligado: `capture_native_ui_scenario`, `capture_browser_scenario`, `capture_electron_scenario`, `capture_process_scenario`, `observe_web_execution`, `observe_web_session`, `observe_javascript_runtime`, `observe_native_calls`, `install_adb_package`, `uninstall_adb_package`, `push_adb_file`, `start_adb_app`, `start_adb_activity`, `stop_adb_app`.
- Chamada negada pelo guard de permissoes: nao repita a mesma chamada e nao procure outro caminho para o mesmo efeito. Diga o que ficou sem resposta e siga com a evidencia estatica disponivel.

## Cancelamento e tempo esgotado

Uma chamada pode ser interrompida porque o usuario parou o chat ou porque passou do tempo limite (30 minutos; em Codex, Grok e Kimi o turno inteiro encerra apos 20 minutos sem evento). A mensagem que chega diz o que fazer:

- "A sessao do servidor rea continua aberta e a evidencia anterior continua valida": o alvo continua aberto. A consulta cancelada pode ainda estar terminando no servidor; consulte de novo sem reabrir, de preferencia com escopo menor.
- "faca close_binary e depois open_binary antes de consultar de novo": o cancelamento pegou a partida do motor nativo. Chame `close_binary`, depois `open_binary` no mesmo alvo, e so entao repita a consulta. Reabrir sem fechar nao e partida limpa.
- "A sessao do servidor rea foi encerrada": o processo foi encerrado. Abra o alvo de novo.

Nao trate uma chamada cancelada como resultado: nenhuma evidencia nova foi produzida por ela.

## Respostas grandes

- Erro do gateway `Resultado de <ferramenta> no servidor rea tem <n> bytes e passa do limite de 1048576 bytes; o conteudo nao foi entregue e nada foi cortado`: a evidencia continua na sessao. Repita com escopo menor, use os parametros de pagina e limite da ferramenta, ou chame `inspect_analysis_view` com a referencia de evidencia informada no erro. Para o registro completo, `export_evidence_bundle` grava em arquivo e voce le por trecho com as ferramentas normais de arquivo.
- Erro do REA `resource_constraint` com `details.resource: "transport"`: mesma recuperacao, usando a referencia em `details.reported_limits.evidence_reference`.
- `binary_session` devolve cerca de 240 KB a cada chamada. Chame so quando precisar saber o alvo aberto, o motor selecionado ou a disponibilidade de uma ferramenta, nao a cada passo.
- Nao repita a mesma analise so para pedir a mesma resposta grande de novo.

## Apps JavaScript grandes: memoria e mapa parcial

- O analisador de JavaScript do REA roda em processo proprio com 1024 MB de memoria por padrao. O parametro max_heap_mb de `analyze_javascript_application` aumenta esse limite.
- O usuario define no cartao REA quanto o agente pode pedir. O valor aparece na linha do REA no indice de MCPs (`max_heap_mb ate <n> nesta maquina`). Pedido acima disso e reduzido pelo LUMECLAW para o limite, com aviso no resultado; so o usuario pode aumentar o limite no cartao.
- Comece sem max_heap_mb. So aumente quando a analise falhar por falta de memoria, um passo por vez (2048, depois 4096, ate o limite), e diga ao usuario quanto pediu.
- Mais memoria nao resolve o mapa parcial: o grafo do REA tem teto fixo de 20.000 nos por arquivo e 100.000 no total. Bundle minificado grande sempre sai parcial. Nesse caso, analise arquivos ou modulos especificos em vez do app inteiro, complete lendo o codigo com as ferramentas de arquivo, e diga no relatorio o que veio do REA e o que veio da leitura direta.

## Binarios nativos (suporte opcional)

Analise estatica de JavaScript/Electron, inventario de pacotes, recursos de PE, .NET e capturas HAR nao dependem de motor nativo. Decompilar um executavel ou biblioteca nativa depende do Ghidra, que e opcional:

- Windows x64 e Linux x64: o usuario instala com um clique em "Instalar suporte a binarios nativos" no cartao REA (cerca de 780 MB). No Windows o suporte e experimental: cobre PE x64 (aplicativos e DLLs) com operacoes de leitura, em disco local; nao cobre anotacoes (`annotate_native_function`, `set_address_name`), caminhos de rede nem outros formatos.
- macOS: o app nao instala; o cartao mostra o passo a passo via Homebrew (`brew install ghidra`) e detecta automaticamente as pastas instaladas para preencher "Ja tenho Ghidra", bastando validar e salvar.
- Se `open_binary` ou uma ferramenta nativa responder `provider_unavailable`, diga ao usuario que falta o suporte a binarios nativos e onde instalar. Nao tente instalar Ghidra, Java ou qualquer outro programa por conta propria, e nao rode `rea setup`.
- Suporte instalado enquanto o REA esta em uso so vale depois que o REA for liberado.

O botao "Diagnostico" do cartao mostra o que esta disponivel nesta maquina. Hopper, IDA, JADX, toolchain Android, Binwalk e Unblob nao sao instalados pelo LUMECLAW.

## Escolha a primeira ferramenta pelo alvo

- ASAR ou arvore JavaScript/Electron extraida: `analyze_javascript_application`.
- Inventario de pacote (ZIP/APK/IPA/MSIX/AppX ou DMG): `open_binary` com o caminho local; `inspect_artifact` quando o grafo e os achados ajudam.
- APK Android (classes, metodos, referencias): `inspect_android_package` e depois as ferramentas Android. Exige JADX fornecido pelo usuario.
- Assembly gerenciado PE/CLI: `inspect_managed_artifact`.
- Imagem de firmware: `inspect_firmware_regions`; `extract_firmware` quando a extracao for pedida, com um diretorio de saida novo e absoluto.
- .NET NativeAOT: analise nativa com Ghidra; veja `references/native-and-artifacts.md`.
- Pagina do usuario ja aberta no navegador: `list_browser_targets`.
- Captura HAR ou mitmproxy guardada: `inspect_web_network_capture`.
- App Electron do usuario ja em execucao: `list_electron_targets`.
- Bytecode EVM local: `inspect_evm_interface`.
- ELF Linux para layout, simbolos e mitigacoes sem abrir desmontador: `inspect_binary_layout`.
- Core dump ELF Linux x86-64: `inspect_recorded_crash`.
- Recursos de um PE (icones, tipos, idiomas): `inspect_pe_resources` com caminho explicito.
- Executavel, biblioteca ou banco de analise nativo: `open_binary` e depois as ferramentas de analise; `binary_overview` quando o contexto do alvo ajudar.

Se o usuario disser so "meu app" sem nome, caminho ou alvo ja escolhido nesta conversa, pergunte qual antes de procurar artefatos. Caminhos em relatorios antigos ou em fixtures de teste nao escolhem o alvo.

## Trabalhe do resumo para o detalhe

Comece pelo resultado padrao e use a evidencia e o grafo que ele traz. Para um app JavaScript ou um ELF de tamanho desconhecido ou grande, chame `analyze_javascript_application` ou `inspect_binary_layout` com `"detail": "summary"` e depois leia o `parent_evidence_id` retido com `inspect_analysis_view`. Pagine as identidades de modulo e selecione o `node_id` devolvido antes de pedir um item. Nao repita uma analise identica nem uma chamada recusada sem mudar a entrada ou resolver o bloqueio.

Quando o ID da evidencia pai nao for conhecido, use `get_evidence_bundle` com `detail: "summary"` e filtros exatos (operacao, SHA-256 do alvo, endereco da funcao) e escolha o ID devolvido, em vez de pedir o pacote completo.

As referencias de evidencia pertencem a conexao: valem enquanto o processo do REA deste chat estiver vivo. `close_binary` apaga os registros retidos; exporte antes de fechar se for precisar deles.

Toda conclusao separa observacao, inferencia e desconhecido. Cite os IDs de evidencia, preserve as limitacoes e a cobertura incompleta, e nunca diga que a analise estatica observou execucao. Pedidos de execucao rodam o alvo declarado; nao amplie o alvo nem a acao alem do que foi pedido.

## Investigacoes maiores

1. Transforme o pedido em uma lista de perguntas e na evidencia que cada resposta exige.
2. Veja a sessao atual do REA, a identidade do artefato e a evidencia ja produzida; reaproveite, nao abra sessao duplicada.
3. Comece pelo menor inventario util. Siga cada pergunta do ponto de entrada ate o resultado, e so amplie quando a evidencia devolvida deixar uma lacuna concreta.
4. Leia recursos e configuracao empacotados junto com o codigo quando afetarem a pergunta; nao deduza comportamento so de nome de arquivo, string ou layout.
5. Use observacao em execucao so quando a evidencia estatica nao responde e o usuario autorizou rodar o alvo.
6. O REA e de um chat por vez e tem um processo so: nao distribua chamadas do REA entre sub-agentes em paralelo. Faca as chamadas neste chat, em sequencia.
7. Mantenha um registro curto dos achados, ligando cada conclusao aos IDs de evidencia, ao tipo de evidencia e ao que continua desconhecido.

Antes de terminar, volte a lista inicial e marque cada pergunta como respondida, respondida em parte ou sem resposta.

## Guias de referencia

Arquivos em `~/.lumeclaw/skills/reverse-engineer-anything/references/`. Leia so o que a tarefa pede, com a ferramenta normal de leitura de arquivo:

- `native-and-artifacts.md`: binarios nativos, assemblies gerenciados, pacotes e extracao.
- `javascript-applications.md`: ASAR, JavaScript extraido, rastreio de funcionalidade e comparacao de versoes.
- `android-applications.md`: APK, classes, metodos e referencias estaticas.
- `runtime-observation.md`: observacao passiva de navegador e Electron.
- `evidence-workflows.md`: paginacao de evidencia, comparacoes, desconhecidos e verificacao.
- `connection-and-recovery.md`: o que fazer quando o REA nao responde, esta em uso ou falta um motor, dentro do LUMECLAW.

Os guias em ingles vem do pacote original e citam comandos da CLI `rea`; no LUMECLAW use sempre as ferramentas pelo gateway.

## Ao terminar

Explique os achados em linguagem simples, ligados a evidencia devolvida. Quando o usuario pedir para construir algo, use as ferramentas normais de codigo e separe o comportamento observado das escolhas de desenho. Feche a sessao nativa com `close_binary` quando a investigacao terminar.
