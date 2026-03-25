# TF - IS - Aula 05 - Cronjobs e Webhooks

Projeto da atividade com:

- webhook em Express
- command executado por `node command [comando]`
- documentação do cron job no Linux/WSL

## Requisitos implementados

- Rota `POST /webhook/payment`
- Command `sync` em `./app/Commands`
- Entrypoint de comandos com `node command [comando]`
- Regra de cron documentada para Linux/WSL

## Resumo da entrega

- Repositório do projeto criado
- Rota `POST /webhook/payment` implementada
- Command `sync` criado em `./app/Commands`
- Regra de cron pronta para configurar no WSL
- Evidência do cron orientada no passo a passo abaixo

## Como executar o projeto

```bash
npm install
npm start
```

Servidor padrão: `http://localhost:3333`

## Estrutura principal

```text
.
|-- app/
|   `-- Commands/
|       `-- sync.js
|-- app.js
|-- command
|-- cronjob.txt
|-- package.json
|-- README.md
`-- server.js
```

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
2. Se quiser descobrir o caminho exato da sua pasta no WSL, confira as pastas do Windows montadas em `/mnt/c`:

```bash
ls /mnt/c/Users
```

3. Entre na pasta do projeto. Se o projeto estiver no Desktop do Windows, normalmente o caminho no WSL será parecido com este:

```bash
cd /mnt/c/Users/User/Desktop/"Nova pasta"
```

Se o nome do seu usuário for diferente de `User`, troque essa parte do caminho.

Uma forma segura de montar o caminho é:

```bash
cd /mnt/c/Users/SEU_USUARIO/Desktop/"Nova pasta"
```

4. Confirme que você está na pasta certa:

```bash
pwd
ls
```

5. Teste o command manualmente dentro do WSL:

```bash
node command sync
```

Saída esperada:

```bash
sync executado
```

6. Abra o crontab:

```bash
crontab -e
```

7. Se for a primeira vez, escolha um editor. O mais simples costuma ser `nano`.
8. No final do arquivo, cole a linha abaixo, ajustando o caminho do projeto conforme a sua máquina:

```cron
*/4 * 10-31 * 1-5 cd /mnt/c/Users/User/Desktop/"Nova pasta" && node command sync >> cron.log 2>&1
```

9. Salve o arquivo e saia do editor.

Se estiver usando `nano`:

```bash
Ctrl + O
Enter
Ctrl + X
```

10. Confira se a regra foi salva:

```bash
crontab -l
```

11. Tire um print da tela mostrando o `crontab -e` ou o `crontab -l` com a regra cadastrada para anexar na entrega.

### Leitura da expressão

- `*/4`: a cada 4 minutos
- `*`: qualquer hora
- `10-31`: do dia 10 até o final possível do mês
- `*`: qualquer mês
- `1-5`: de segunda a sexta

### Checklist rapido da entrega

- Projeto publicado no GitHub
- Rota `POST /webhook/payment` funcionando
- Command `sync` funcionando com `node command sync`
- Regra do cron adicionada no WSL com `crontab -e`
- Print do cron job salvo para anexar no formulário

## Comandos prontos para copiar

### No Windows PowerShell

Instalar dependencias:

```powershell
cd "C:\Users\User\Desktop\Nova pasta"
npm install
```

Iniciar o servidor:

```powershell
cd "C:\Users\User\Desktop\Nova pasta"
npm start
```

Executar o command:

```powershell
cd "C:\Users\User\Desktop\Nova pasta"
node command sync
```

Testar o webhook:

```powershell
Invoke-RestMethod -Method Post -Uri "http://localhost:3333/webhook/payment" -ContentType "application/json" -Body '{"event":"payment.approved"}'
```

### No WSL

Entrar na pasta do projeto:

```bash
cd /mnt/c/Users/User/Desktop/"Nova pasta"
```

Testar o command:

```bash
node command sync
```

Abrir o crontab:

```bash
crontab -e
```

Listar a regra salva:

```bash
crontab -l
```

Linha do cron para colar:

```cron
*/4 * 10-31 * 1-5 cd /mnt/c/Users/User/Desktop/"Nova pasta" && node command sync >> cron.log 2>&1
```

## Evidências para entrega

- Repositório do projeto criado
- Implementação da rota de webhook
- Implementação do command em `./app/Commands/sync.js`
- Print do `crontab -e` no Linux/WSL com a regra acima
