import React from "react";

function Navbar() {
  return (
    <nav
      style={{
        display: "flex",
        alignItems: "center",
        justifyContent: "space-between",
        padding: "12px 30px",
        backgroundColor: "#f8f9fa",
        boxShadow: "0 2px 5px rgba(0,0,0,0.1)",
      }}
    >
      <div style={{ display: "flex", alignItems: "center" }}>
        <img
          src="/assets/logo/Pharma360_Premium_Logo.svg"
          alt="Pharma360 Logo"
          style={{ height: "60px", marginRight: "12px" }}
        />
        <span
          style={{
            fontSize: "22px",
            fontWeight: "600",
            color: "#0F4C70",
            letterSpacing: "0.5px",
          }}
        >
          Pharma360
        </span>
      </div>

      <div style={{ display: "flex", gap: "20px", fontSize: "18px" }}>
        <a href="#" style={{ color: "#0F4C70", textDecoration: "none" }}>
          Accueil
        </a>
        <a href="#" style={{ color: "#0F4C70", textDecoration: "none" }}>
          Produits
        </a>
        <a href="#" style={{ color: "#0F4C70", textDecoration: "none" }}>
          Statistiques
        </a>
      </div>
    </nav>
  );
}

export default Navbar;
