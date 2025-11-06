
const express = require('express');
const cors = require('cors');
const produitsRouter = require('./routes/produits');

const app = express();
app.use(cors());
app.use(express.json());

app.use('/api/produits', produitsRouter);

const PORT = process.env.PORT || 3000;
app.listen(PORT, () => console.log(`✅ Serveur démarré sur http://localhost:${PORT}`));
