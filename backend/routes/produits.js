const express = require('express');
const router = express.Router();
const pool = require('../db');

// CREATE - ajouter produit
router.post('/', async (req, res) => {
  try {
    const { nom, prix, quantite } = req.body;
    if (!nom || prix === undefined) {
      return res.status(400).json({ error: 'nom et prix requis' });
    }

    const result = await pool.query(
      'INSERT INTO produits (nom, prix, quantite) VALUES ($1, $2, $3) RETURNING *',
      [nom, prix, quantite ?? 0]
    );
    res.status(201).json(result.rows[0]);
  } catch (err) {
    console.error(err);
    res.status(500).json({ error: 'Erreur serveur' });
  }
});

// READ - lister tous les produits
router.get('/', async (req, res) => {
  try {
    const result = await pool.query('SELECT * FROM produits ORDER BY id DESC');
    res.json(result.rows);
  } catch (err) {
    console.error(err);
    res.status(500).json({ error: 'Erreur serveur' });
  }
});

// READ - récupérer un produit par id
router.get('/:id', async (req, res) => {
  try {
    const { id } = req.params;
    const result = await pool.query('SELECT * FROM produits WHERE id = $1', [id]);
    if (result.rowCount === 0) {
      return res.status(404).json({ error: 'Produit non trouvé' });
    }
    res.json(result.rows[0]);
  } catch (err) {
    console.error(err);
    res.status(500).json({ error: 'Erreur serveur' });
  }
});

// UPDATE - modifier produit
router.put('/:id', async (req, res) => {
  try {
    const { id } = req.params;
    const { nom, prix, quantite } = req.body;

    const q = `
      UPDATE produits SET
        nom = COALESCE($1, nom),
        prix = COALESCE($2, prix),
        quantite = COALESCE($3, quantite)
      WHERE id = $4
      RETURNING *`;

    const result = await pool.query(q, [nom, prix, quantite, id]);
    if (result.rowCount === 0) {
      return res.status(404).json({ error: 'Produit non trouvé' });
    }
    res.json(result.rows[0]);
  } catch (err) {
    console.error(err);
    res.status(500).json({ error: 'Erreur serveur' });
  }
});

// DELETE - supprimer produit
router.delete('/:id', async (req, res) => {
  try {
    const { id } = req.params;
    const result = await pool.query(
      'DELETE FROM produits WHERE id = $1 RETURNING *',
      [id]
    );
    if (result.rowCount === 0) {
      return res.status(404).json({ error: 'Produit non trouvé' });
    }
    res.json({ message: 'Produit supprimé', produit: result.rows[0] });
  } catch (err) {
    console.error(err);
    res.status(500).json({ error: 'Erreur serveur' });
  }
});

module.exports = router;
