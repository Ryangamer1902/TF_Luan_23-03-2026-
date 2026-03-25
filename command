const path = require('path');

const commandName = process.argv[2];

if (!commandName) {
  console.error('Informe um comando. Exemplo: node command sync');
  process.exit(1);
}

try {
  const commandPath = path.join(__dirname, 'app', 'Commands', commandName);
  const command = require(commandPath);

  if (typeof command.handle !== 'function') {
    throw new Error(`O comando ${commandName} não exporta handle().`);
  }

  Promise.resolve(command.handle())
    .catch((error) => {
      console.error(`Erro ao executar o comando ${commandName}:`, error.message);
      process.exit(1);
    });
} catch (error) {
  console.error(`Comando não encontrado: ${commandName}`);
  process.exit(1);
}
