// 1. Imports
const express = require('express');
const cors = require('cors');
const helmet = require('helmet');

// 2. Create app
const app = express();

// 3. Security & parsing middleware
app.use(helmet());
app.use(
  cors({
    origin: process.env.CORS_ORIGIN || 'http://localhost:3000',
  })
);
app.use(express.json());

// 4. Routes
app.get('/api/health', (req, res) => {
  res.status(200).json({ success: true, data: { status: 'ok' } });
});

// 5. 404 handler (no '*' path in Express 5)
app.use((req, res) => {
  res.status(404).json({ success: false, error: 'Route not found' });
});

// 6. Error handler (must be last and have all 4 args)
app.use((err, req, res, next) => {
  console.error(err);
  res.status(500).json({ success: false, error: 'Internal server error' });
});

// 7. Export
module.exports = app;