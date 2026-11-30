# Instalação da Judite no seu PC

Guia para rodar a Judite num computador próprio, que precisa ficar **ligado e conectado** para ela responder e mandar as rotinas do dia.

Referência: OpenClaw 2026.11.12 (Node 24.16 ou mais novo).

## 0. Antes de começar

Você vai precisar de:

- **Um chip dedicado para a Judite**, com WhatsApp instalado num celular. A conexão é feita pelo WhatsApp Web, que não é oficial e pode levar a restrição ou bloqueio do número. Por isso, não use o seu número pessoal.
- **Uma chave da API da Anthropic** ([console](https://console.anthropic.com)). Defina também um limite de gasto mensal.
- **Um projeto no Google Cloud** com as APIs do Gmail e do Google Calendar ativadas e um cliente OAuth do tipo "App para computador". Deixe a tela de consentimento em modo de teste, só com o seu e-mail como usuário de teste. Baixe o `client_secret.json`.

## 1. Instalar o OpenClaw

**Linux ou macOS:**

```bash
curl -fsSL https://openclaw.ai/install.sh | bash -s -- --no-onboard
```

**Windows:** use o app **Windows Hub** (recomendado pela documentação, ele já sobe o gateway no WSL) ou instale o WSL2 com Ubuntu e siga os passos de Linux dentro dele.

## 2. Segredos

```bash
cp .env.example ~/.openclaw/.env
chmod 600 ~/.openclaw/.env
# edite ~/.openclaw/.env e preencha os valores
```

## 3. Configuração

```bash
cp config/openclaw.json5.example ~/.openclaw/openclaw.json
openclaw onboard --anthropic-api-key "$ANTHROPIC_API_KEY" --install-daemon
```

Se o onboarding alterar algo da configuração, confira se `channels.whatsapp`, `tools`, `approvals` e `skills` continuam iguais ao arquivo deste repositório.

## 4. Personalidade, regras e skills

```bash
./scripts/instalar-workspace.sh
```

Rode de novo sempre que atualizar os arquivos de `workspace/` aqui no repositório.

## 5. Política de aprovação

```bash
openclaw approvals set --file config/exec-approvals.json5
openclaw approvals get
```

## 6. Gmail e Google Agenda (gog)

Instale o `gogcli` (`brew install gogcli` no macOS ou Linux com Homebrew; veja https://gogcli.sh para outras opções). Depois, **num terminal seu, nunca pelo chat**:

```bash
gog auth keyring file          # guarda os tokens num arquivo protegido por senha
gog auth credentials ~/Downloads/client_secret.json
gog auth add SEU_EMAIL@gmail.com --services gmail,calendar
gog auth list --check
```

Autorize **apenas** `gmail` e `calendar`. Depois disso, apague o `client_secret.json` da pasta de downloads.

## 7. WhatsApp

```bash
openclaw plugins install npm:@openclaw/whatsapp
openclaw gateway restart
openclaw channels login --channel whatsapp
```

Escaneie o QR com o celular do **chip da Judite** (Aparelhos conectados). Em seguida, mande um "oi" do seu número pessoal para o número dela.

## 8. Rotinas do dia

```bash
source ~/.openclaw/.env
./scripts/criar-automacoes.sh
```

Isso cria o briefing às 7h, a cobrança às 13h e o fechamento às 18h30, no horário de Brasília.

## 9. Conferência

```bash
openclaw doctor
openclaw sandbox explain
openclaw skills list        # deve mostrar gog, rotina-diaria e triagem-email
```

Teste no WhatsApp, nesta ordem:

1. "O que tenho na agenda amanhã?" deve responder sem pedir aprovação.
2. "Quais e-mails não lidos de hoje importam?" também deve responder sem pedir aprovação.
3. "Cria um evento amanhã às 15h chamado Teste." Ela deve mostrar o evento, pedir seu "sim" e depois mandar um pedido de aprovação com 👍/👎.

## Manutenção

- Atualize com frequência: `openclaw update`, depois `openclaw doctor`.
- Faça backup do diretório `~/.openclaw` (ele guarda a sessão do WhatsApp, a memória e os tokens). Não o coloque em pastas sincronizadas como Dropbox ou OneDrive.
- Se o PC desligar, a Judite fica fora do ar até ele voltar, e as rotinas daquele horário não são enviadas.
