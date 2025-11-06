const { Pool } = require('pg');

const pool = new Pool({
  user: 'postgres',
  host: 'localhost',
  database: 'phama360',
  password: '1234',   // نفس كلمة السر اللي دخلت بيها في psql
  port: 5432,
});

pool.connect()
  .then(() => console.log('✅ Connecté à PostgreSQL avec succès !'))
  .catch(err => console.error('❌ Erreur de connexion à PostgreSQL', err));

module.exports = pool;
