process.env.USE_FIRESTORE = "true";

const { ensureFirestoreSeeded, getDataSource } = require("./store");

async function run() {
  await ensureFirestoreSeeded();
  console.log(`Seed complete using ${getDataSource()} storage.`);
}

run().catch((error) => {
  console.error("Failed to seed Firestore.", error);
  process.exitCode = 1;
});
