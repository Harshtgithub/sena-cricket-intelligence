const express = require("express");
const cors = require("cors");

const app = express();
const port = Number(process.env.PORT || 4000);
const analyticsUrl = process.env.ANALYTICS_URL || "http://localhost:8000";

app.use(cors());
app.use(express.json());

app.get("/api/health", (_req, res) => {
  res.json({ service: "sena-api", status: "ok", analyticsUrl });
});

app.get("/api/overview", (_req, res) => {
  res.json({
    product: "SENA",
    descriptor: "Cricket Intelligence & Performance Analytics",
    status: "prototype",
    formats: ["T20"],
    competitions: ["IPL", "International T20"],
    dataNotice: "Illustrative demo data only; connect validated ball-by-ball records before analytical use."
  });
});

app.get("/api/analytics/health", async (_req, res) => {
  try {
    const response = await fetch(`${analyticsUrl}/health`);
    const body = await response.json();
    res.status(response.status).json(body);
  } catch (error) {
    res.status(503).json({ status: "unavailable", message: error.message });
  }
});

app.use((err, _req, res, _next) => {
  console.error(err);
  res.status(500).json({ error: "Internal server error" });
});

app.listen(port, () => console.log(`SENA API listening on ${port}`));
