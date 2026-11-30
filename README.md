# Judite

Assistente pessoal no WhatsApp, integrada ao Claude, ao Gmail e ao Google Agenda, para ajudar na organização do dia a dia. Se ela não resolver o seu problema de procastinação, desiste!

A Judite é uma instalação configurada do [OpenClaw](https://docs.openclaw.ai) rodando num PC próprio. Este repositório guarda a configuração, a personalidade, as skills próprias e a documentação. **Ele não guarda segredos.**

## O que ela faz

- Conversa com você pelo WhatsApp, num número dedicado.
- Lê a agenda e os e-mails, resume o que importa e responde perguntas.
- Cria eventos e envia e-mails **só com a sua aprovação**.
- Todo dia: briefing às 7h, cobrança das tarefas às 13h e fechamento às 18h30.

## Estrutura

```
config/
  openclaw.json5.example   configuração do OpenClaw (sem segredos)
  exec-approvals.json5     o que roda sem perguntar (só leitura de Gmail/Agenda)
workspace/
  SOUL.md                  personalidade
  AGENTS.md                regras de operação e de segurança
  USER.md                  suas preferências
  IDENTITY.md              nome e emoji
  skills/
    rotina-diaria/         briefing, cobrança e fechamento
    triagem-email/         como ler, classificar e responder e-mails
scripts/
  instalar-workspace.sh    copia workspace/ para ~/.openclaw/workspace
  criar-automacoes.sh      cria as três rotinas do dia
docs/
  instalacao-pc.md         passo a passo da instalação
  seguranca.md             riscos e travas
.env.example               variáveis de ambiente necessárias
```

## Começando

Siga [docs/instalacao-pc.md](docs/instalacao-pc.md).

## Licença

MIT
