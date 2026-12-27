const express = require("express");

const homeRoutes = require("./routes/homeRoutes");
const healthRoutes = require("./routes/healthRoutes");

const notFound = require("./middleware/notFound");
const errorHandler = require("./middleware/errorHandler");

const app = express();

// Parse incoming JSON requests
app.use(express.json({ limit: "100kb" }));

// Application routes
app.use("/", homeRoutes);
app.use("/api/health", healthRoutes);

// Handle unknown routes
app.use(notFound);

// Handle application errors
app.use(errorHandler);

module.exports = app;