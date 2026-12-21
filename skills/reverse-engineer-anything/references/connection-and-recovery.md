# Conexao e recuperacao no LUMECLAW

Leia este guia so diante de um bloqueio observado: o REA nao aparece, a chamada foi recusada, a sessao caiu ou falta um motor. Mantenha o alvo e a pergunta do usuario em vista, explique o que impediu a operacao e qual e o proximo passo util; depois do reparo, retome a investigacao.

No LUMECLAW o REA ja vem instalado com o app e e gerenciado pelo cartao REA da pagina MCP Servers. Nao rode `rea setup`, `rea doctor`, `npx rea-agents` nem registre o REA em outros clientes: nada disso muda o que este chat alcanca. Quem liga, desliga, libera e instala o suporte nativo e o usuario, pelo cartao.

## Escolha o remedio pela falha observada

| Observacao | Significado e proximo passo |
| --- | --- |
| O servidor `rea` nao esta no catalogo de MCPs do chat | O cartao REA esta desligado, ou o indice compacto de MCPs esta desligado (com o catalogo completo o REA nao fica disponivel). Peca ao usuario para ligar o cartao e manter o indice compacto ligado. |
| `Servidor rea: ... Tente novamente em instantes` no `mcp_schema` | As ferramentas ainda estao sendo descobertas depois de ligar o cartao. Espere e consulte de novo; leva ate 60 segundos. |
| `Tool "<nome>" nao existe no servidor rea. Tools proximas: ...` | O nome esta errado. Use uma das ferramentas listadas. |
| `REA em uso no chat <titulo>; libere pelo cartao REA ou aguarde` | Outro chat e o dono do processo. Nao repita em laco. O usuario libera pelo botao "Liberar REA" (encerra a sessao do outro chat) ou espera. |
| `Invocacao de <ferramenta> no servidor rea negada pelo guard de permissoes` | O usuario negou uma acao de risco. Nao repita nem contorne; siga com a evidencia estatica. |
| `REA desligado (...); a chamada em andamento foi interrompida` | O cartao foi desligado ou o REA foi liberado durante a chamada. A sessao acabou; so continue se o usuario ligar de novo, e abra o alvo outra vez. |
| Aviso de que a sessao anterior foi perdida porque o processo caiu | Processo novo. `open_binary` de novo; os IDs de evidencia antigos nao valem. |
| `REA indisponivel: o encerramento do processo anterior nao foi confirmado (processos restantes: ...)` | Sobrou processo da sessao anterior. O usuario tenta "Liberar REA" de novo no cartao; informe os PIDs da mensagem. |
| `REA-NODE-INCOMPATIVEL` ou `REA-ENTRADA-AUSENTE` | Problema de instalacao do app (versao do Node ou pacote ausente). Repasse a mensagem ao usuario; o cartao mostra o mesmo motivo. |
| `provider_unavailable` ou ferramenta marcada como indisponivel | Falta o motor daquela operacao. Leia o diagnostico da operacao ou `binary_session` (`result.tool_availability`). Para Ghidra, o usuario instala ou aponta pelo cartao; os demais motores sao por conta do usuario. |
| Timeout ou cancelamento | Siga a instrucao da propria mensagem (ver "Cancelamento e tempo esgotado" no `SKILL.md`). |
| Resultado acima do limite | Ver "Respostas grandes" no `SKILL.md`. |

## O que nao depende de motor

Analise estatica de JavaScript e inventario comum de ZIP nao precisam de Hopper nem de Ghidra. Inspecao de HAR e offline e nao precisa de navegador aberto. Decompilacao nativa, analise Android e extracao de firmware tem pre-requisitos proprios. Use o inventario e a evidencia estatica disponiveis quando eles respondem parte da pergunta, e nomeie separadamente a evidencia que ficou indisponivel.

Nao troque o alvo por outro. Observacoes feitas com ferramentas comuns de shell devem ser rotuladas como tais: so a saida real do REA e evidencia do REA.

## Depois de um reparo

Quando o usuario ligar o cartao, liberar o REA ou instalar o suporte nativo, confirme com uma chamada leve (por exemplo `mcp_schema` de `open_binary`) e retome a tarefa original do ponto em que parou. Suporte nativo instalado com o REA em uso so passa a valer depois que o REA for liberado: se o `provider_unavailable` continuar logo apos a instalacao, peca ao usuario para usar "Liberar REA" e abra o alvo de novo.
