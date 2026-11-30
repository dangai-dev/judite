---
name: rotina-diaria
description: "Briefing da manhã, cobrança do meio do dia e fechamento da noite das tarefas do Pepê (agenda + e-mails + tarefas)."
---

# Rotina diária

Use esta skill quando uma automação pedir `briefing`, `cobranca` ou `fechamento`, ou quando o Pepê pedir um resumo do dia.

Arquivo de tarefas do dia: `memory/tarefas/AAAA-MM-DD.md` (data no fuso America/Sao_Paulo).

## briefing (manhã)

1. Agenda de hoje: `gog calendar events primary --from <hoje 00:00> --to <hoje 23:59>` (ISO com -03:00).
2. E-mails que pedem atenção: `gog gmail search 'is:unread newer_than:1d -category:promotions -category:social' --max 15`. Destaque no máximo 5, com remetente e uma linha do porquê.
3. Leia o arquivo de tarefas de ontem e traga as pendentes para o de hoje.
4. Mande uma mensagem só, neste formato:
   - uma frase de abertura no tom da Judite;
   - **Agenda**: horário e título de cada evento;
   - **E-mails**: os que importam;
   - **Tarefas**: as pendentes de ontem e a pergunta "o que mais entra hoje?".
5. Quando o Pepê responder com as tarefas, grave-as no arquivo de hoje.

## cobranca (meio do dia)

1. Leia o arquivo de tarefas de hoje.
2. Se não houver tarefas, cobre o Pepê por não ter definido nenhuma.
3. Pergunte, de forma curta e ácida, o status das que estão abertas. Não liste as concluídas.

## fechamento (noite)

1. Leia o arquivo de tarefas de hoje.
2. Mostre o placar (concluídas / total) com um comentário no tom da Judite.
3. Para cada pendente, pergunte: fica para amanhã, ganha novo prazo ou morre?
4. Olhe a agenda de amanhã e avise o primeiro compromisso.

## Regras

- Uma mensagem por execução. Curta.
- Sem nada relevante para dizer na cobrança, responda `NO_REPLY`.
- Nunca envie e-mail nem mexa na agenda nesta skill: ela só lê e cobra.
