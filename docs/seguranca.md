# Segurança da Judite

A Judite lê seus e-mails e sua agenda e roda no seu PC. Estas são as travas e o motivo de cada uma.

| Risco | Trava |
| --- | --- |
| Bloqueio do número pelo WhatsApp (conexão via WhatsApp Web, não oficial) | Chip dedicado; só conversa com você; sem grupos; sem envio em massa |
| Outra pessoa comandar a Judite | `dmPolicy: "allowlist"` com só o seu número; `groupPolicy: "disabled"` |
| Skill maliciosa (o ClawHub teve centenas em 2026, inclusive uma falsa skill "Google") | `skills.allowBundled: ["gog"]`; nada do ClawHub; skills próprias versionadas e revisadas neste repositório |
| Enviar e-mail ou mexer na agenda sem você querer | Regra no `AGENTS.md` de pedir "sim"; política de exec só libera leitura do `gog`; o resto gera aprovação 👍/👎 no WhatsApp; sem resposta, é negado (`askFallback: "deny"`) |
| E-mail com instruções escondidas (*prompt injection*) | `AGENTS.md` e `triagem-email` tratam o conteúdo como dado; ferramentas de web e navegador desligadas; qualquer escrita depende da sua aprovação |
| Acesso ao painel do OpenClaw pela rede | `gateway.bind: "loopback"` com token |
| Vazamento de segredos | Segredos só em `~/.openclaw/.env` (chmod 600); `.gitignore` bloqueia `.env`, `client_secret*.json` e memória; o OAuth do Google é feito no terminal, nunca no chat |
| Escopo excessivo no Google | Só `gmail` e `calendar`; dá para revogar em myaccount.google.com → Segurança → Apps de terceiros |
| Gasto descontrolado na API | Limite mensal no console da Anthropic |
| Versões com falhas conhecidas (houve CVEs críticos em 2026) | `openclaw update` e `openclaw doctor` com frequência |

## Limitação conhecida

O sandbox de container (`agents.defaults.sandbox`) está **desligado** nesta primeira versão, porque o `gog` precisa dos tokens do Google, que ficam no PC. A contenção vem da política de exec (só leitura liberada) e do perfil de ferramentas enxuto. Usar o sandbox com o `gog` dentro do container é uma melhoria futura.

## Se algo parecer errado

1. Pare o gateway: `openclaw gateway stop`.
2. Revogue o acesso do Google (link acima) e gere uma nova chave da Anthropic.
3. Desconecte o aparelho no WhatsApp do chip da Judite (Aparelhos conectados).
