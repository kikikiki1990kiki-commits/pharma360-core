const pool = require('./database');

(async () => {
  try {
    const result = await pool.query('SELECT NOW()');
    console.log('✅ Connecté à PostgreSQL avec succès !');
    console.log('📅 Heure actuelle du serveur PostgreSQL :', result.rows[0]);
  } catch (err) {
    console.error('❌ Erreur de connexion :', err);
  } finally {
    pool.end();
  }
})();
