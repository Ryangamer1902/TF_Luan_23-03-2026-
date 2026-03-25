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

### Passo a passo no WSL

1. Abra o WSL.
2. Entre na pasta do projeto. Se o projeto estiver no Desktop do Windows, normalmente o caminho no WSL será parecido com este:

```bash
cd /mnt/c/Users/User/Desktop/"Nova pasta"
```

3. Confirme que você está na pasta certa:

```bash
pwd
ls
```

4. Teste o command manualmente dentro do WSL:

```bash
node command sync
```

Saída esperada:

```bash
sync executado
```

5. Abra o crontab:

```bash
crontab -e
```

6. Se for a primeira vez, escolha um editor. O mais simples costuma ser `nano`.
7. No final do arquivo, cole a linha abaixo, ajustando o caminho do projeto conforme a sua máquina:

```cron
*/4 * 10-31 * 1-5 cd /mnt/c/Users/User/Desktop/"Nova pasta" && node command sync >> cron.log 2>&1
```

8. Salve o arquivo e saia do editor.

Se estiver usando `nano`:

```bash
Ctrl + O
Enter
Ctrl + X
```

9. Confira se a regra foi salva:

```bash
crontab -l
```

10. Tire um print da tela mostrando o `crontab -e` ou o `crontab -l` com a regra cadastrada para anexar na entrega.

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
