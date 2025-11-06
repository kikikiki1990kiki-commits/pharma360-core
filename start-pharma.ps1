// safeExecutor.js
import express from "express";

const app = express();

app.get("/", (req, res) => {
  res.send("✅ Pharma360 Safe Executor is running successfully!");
});

app.listen(process.env.PORT || 4000, () => {
  console.log("🚀 Server running on port", process.env.PORT || 4000);
});
