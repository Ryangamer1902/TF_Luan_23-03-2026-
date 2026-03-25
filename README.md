# TF - IS - Aula 05 - Cronjobs e Webhooks

## Requisitos implementados

- Rota `POST /webhook/payment`
- Command `sync` em `./app/Commands`
- Entrypoint de comandos com `node command [comando]`
- Regra de cron documentada para Linux/WSL

## Como executar o projeto

```bash
npm install
npm start
```

Servidor padrão: `http://localhost:3333`

## Testar o webhook

```bash
curl -X POST http://localhost:3333/webhook/payment \
  -H "Content-Type: application/json" \
  -d '{"event":"payment.approved"}'
```

Ao receber o payload acima, o console exibirá:

```bash
Evento recebido: payment.approved
```

## Executar o command

```bash
node command sync
```

Saída esperada:

```bash
sync executado
```

## Cron job no Linux/WSL

Abra o crontab:

```bash
crontab -e
```

Adicione a linha abaixo, ajustando o caminho do projeto conforme a sua máquina:

```cron
*/4 * 10-31 * 1-5 cd /caminho/do/projeto && node command sync >> cron.log 2>&1
```

### Leitura da expressão

- `*/4`: a cada 4 minutos
- `*`: qualquer hora
- `10-31`: do dia 10 até o final possível do mês
- `*`: qualquer mês
- `1-5`: de segunda a sexta

## Evidências para entrega

- Repositório do projeto criado
- Implementação da rota de webhook
- Implementação do command em `./app/Commands/sync.js`
- Print do `crontab -e` no Linux/WSL com a regra acima
