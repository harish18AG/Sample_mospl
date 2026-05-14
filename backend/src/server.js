require('dotenv').config();
const cors = require('cors');
const express = require('express');
const helmet = require('helmet');
const morgan = require('morgan');
const rateLimit = require('express-rate-limit');
const routes = require('./routes');
const { initializeFirebase } = require('./services/firebase');

initializeFirebase();
const app = express();
app.use(helmet());
app.use(cors({ origin: process.env.CORS_ORIGIN?.split(',') || '*' }));
app.use(express.json({ limit: '1mb' }));
app.use(morgan('combined'));
app.use(rateLimit({ windowMs: 60_000, limit: 180 }));
app.get('/health', (_, res) => res.json({ status: 'ok', service: 'mospl-api' }));
app.use('/api', routes);
app.use((req, res) => res.status(404).json({ error: 'Route not found' }));
app.use((error, req, res, next) => {
  console.error(error);
  return res.status(500).json({ error: 'Internal server error' });
});

const port = process.env.PORT || 8080;
if (require.main === module) app.listen(port, () => console.log(`MOSPL API listening on ${port}`));
module.exports = app;
