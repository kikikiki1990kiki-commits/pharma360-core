import React, { useEffect, useState } from "react";
import Navbar from "./component/Navbar"; // ✅ المسار الصحيح حسب مجلدك
import "./App.css";

function App() {
  const [produits, setProduits] = useState([]);

  // 🧠 جلب البيانات من الـ backend
  useEffect(() => {
    fetch("http://localhost:3000/api/produits")
      .then((res) => res.json())
      .then((data) => setProduits(data))
      .catch((err) => console.error("Erreur de chargement :", err));
  }, []);

  return (
    <>
      {/* ✅ الشريط العلوي فيه شعار Pharma360 */}
      <Navbar />

      {/* ✅ المحتوى الرئيسي */}
      <div className="App" style={{ padding: "30px" }}>
        <h1 style={{ color: "#0F4C70", marginBottom: "20px" }}>
          Liste des Produits
        </h1>

        {produits.length > 0 ? (
          <ul style={{ listStyle: "none", padding: 0 }}>
            {produits.map((p) => (
              <li
                key={p.id}
                style={{
                  borderBottom: "1px solid #ccc",
                  padding: "10px 0",
                  fontSize: "18px",
                }}
              >
                <b>{p.nom}</b> — {p.prix} DT — Stock: {p.stock}
              </li>
            ))}
          </ul>
        ) : (
          <p style={{ color: "#999" }}>Chargement des produits...</p>
        )}
      </div>
    </>
  );
}

export default App;



