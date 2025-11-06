const express = require('express');
const cors = require('cors');
const Database = require('better-sqlite3');
const bodyParser = require('body-parser');
const path = require('path');

const app = express();
app.use(cors());
app.use(bodyParser.json());

const dbFile = path.join(__dirname, 'pharma360.db');
const db = new Database(dbFile);

db.exec(`
CREATE TABLE IF NOT EXISTS products (
  id INTEGER PRIMARY KEY AUTOINCREMENT,
  ref TEXT,
  name TEXT,
  price REAL,
  stock INTEGER,
  created_at DATETIME DEFAULT CURRENT_TIMESTAMP
)
`);

app.get('/health', (req, res) => {
  res.json({ status: 'ok' });
});

const PORT = 4000;
app.listen(PORT, () => {
  console.log("🚀 Pharma360 Backend running on port " + PORT);
});
