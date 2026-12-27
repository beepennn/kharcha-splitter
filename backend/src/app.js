const express = require("express");

const homeRoutes = require("./routes/homeRoutes");
const healthRoutes = require("./routes/healthRoutes");

const app = express();

app.use(express.json());

app.use("/", homeRoutes);
app.use("/api/health", healthRoutes);

module.exports = app;