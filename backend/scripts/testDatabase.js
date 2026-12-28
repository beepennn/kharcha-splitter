require("dotenv").config();

const prisma = require("../src/config/database");

async function testDatabase() {
  try {
    await prisma.$connect();

    console.log("Database connected successfully");

    const users = await prisma.user.findMany({
      select: {
        id: true,
        name: true,
      },

      orderBy: {
        id: "asc",
      },
    });

    console.log("\nUsers:");
    console.table(users);

    const expenses = await prisma.expense.findMany({
      select: {
        title: true,
        amount: true,

        payer: {
          select: {
            name: true,
          },
        },
      },

      orderBy: {
        id: "asc",
      },
    });

    console.log("\nExpenses:");

    console.table(
      expenses.map((expense) => ({
        title: expense.title,
        amount: expense.amount.toFixed(2),
        paidBy: expense.payer.name,
      }))
    );
  } catch (error) {
    console.error("Database test failed:", error.name);
    console.error("Error code:", error.code || "Unknown");

    process.exitCode = 1;
  } finally {
    await prisma.$disconnect();
  }
}

testDatabase();