const prisma = require("../config/database");

const getHealth = (req, res) => {
  res.status(200).json({
    success: true,
    message: "Server is running",
  });
};

const getDatabaseHealth = async (req, res) => {
  try {
    await prisma.$queryRaw`SELECT 1`;

    return res.status(200).json({
      success: true,
      message: "Database connection successful",
    });
  } catch (error) {
    console.error("Database health check failed:", error.name);

    return res.status(503).json({
      success: false,
      message: "Database service unavailable",
    });
  }
};

module.exports = {
  getHealth,
  getDatabaseHealth,
};