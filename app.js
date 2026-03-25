const express = require('express');

const app = express();

app.use(express.json());

app.post('/webhook/payment', (req, res) => {
  const { event } = req.body || {};

  console.log(`Evento recebido: ${event}`);

  return res.status(200).json({
    message: 'Webhook processado com sucesso.'
  });
});

module.exports = app;
