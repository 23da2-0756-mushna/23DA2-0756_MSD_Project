const fs = require("fs");
const path = require("path");
const { initialData } = require("./seed");

const dataDir = path.join(__dirname, "..", "data");
const dataFile = path.join(dataDir, "db.json");

let firestoreSeedPromise;

function ensureLocalStore() {
  if (!fs.existsSync(dataDir)) {
    fs.mkdirSync(dataDir, { recursive: true });
  }

  if (!fs.existsSync(dataFile)) {
    fs.writeFileSync(dataFile, JSON.stringify(initialData, null, 2));
  }
}

function readLocalStore() {
  ensureLocalStore();
  return JSON.parse(fs.readFileSync(dataFile, "utf8"));
}

function writeLocalStore(data) {
  ensureLocalStore();
  fs.writeFileSync(dataFile, JSON.stringify(data, null, 2));
}

function isTruthy(value) {
  return ["1", "true", "yes"].includes(String(value || "").toLowerCase());
}

function shouldUseFirestore() {
  return (
    isTruthy(process.env.USE_FIRESTORE) ||
    Boolean(
      process.env.FUNCTION_TARGET ||
        process.env.K_SERVICE ||
        process.env.FIRESTORE_EMULATOR_HOST
    )
  );
}

function getFirestore() {
  if (!shouldUseFirestore()) {
    return null;
  }

  const admin = require("firebase-admin");
  if (!admin.apps.length) {
    admin.initializeApp();
  }

  return admin.firestore();
}

async function ensureFirestoreSeeded() {
  const db = getFirestore();
  if (!db) {
    return;
  }

  if (!firestoreSeedPromise) {
    firestoreSeedPromise = (async () => {
      const metadataRef = db.collection("_app").doc("bootstrap");
      const metadataSnapshot = await metadataRef.get();

      if (metadataSnapshot.exists) {
        return;
      }

      const productsSnapshot = await db.collection("products").limit(1).get();
      if (!productsSnapshot.empty) {
        await metadataRef.set(
          {
            seededAt: new Date().toISOString(),
            source: "detected-existing-data"
          },
          { merge: true }
        );
        return;
      }

      const batch = db.batch();

      for (const user of initialData.users) {
        batch.set(db.collection("users").doc(user.id), user);
      }

      for (const product of initialData.products) {
        batch.set(db.collection("products").doc(String(product.id)), product);
      }

      for (const promoCode of initialData.promoCodes) {
        batch.set(
          db.collection("promoCodes").doc(promoCode.code.toLowerCase()),
          promoCode
        );
      }

      batch.set(metadataRef, {
        seededAt: new Date().toISOString(),
        source: "initialData"
      });

      await batch.commit();
    })().catch((error) => {
      firestoreSeedPromise = undefined;
      throw error;
    });
  }

  return firestoreSeedPromise;
}

function clone(value) {
  return JSON.parse(JSON.stringify(value));
}

async function findUserByEmail(email) {
  const normalizedEmail = String(email).trim().toLowerCase();
  const db = getFirestore();

  if (!db) {
    const store = readLocalStore();
    return (
      store.users.find(
        (entry) => entry.email.toLowerCase() === normalizedEmail
      ) || null
    );
  }

  await ensureFirestoreSeeded();
  const snapshot = await db
    .collection("users")
    .where("email", "==", normalizedEmail)
    .limit(1)
    .get();

  return snapshot.empty ? null : snapshot.docs[0].data();
}

async function createUser(user) {
  const db = getFirestore();

  if (!db) {
    const store = readLocalStore();
    store.users.push(user);
    writeLocalStore(store);
    return clone(user);
  }

  await ensureFirestoreSeeded();
  await db.collection("users").doc(user.id).set(user);
  return clone(user);
}

async function getProducts() {
  const db = getFirestore();

  if (!db) {
    return readLocalStore().products;
  }

  await ensureFirestoreSeeded();
  const snapshot = await db.collection("products").get();
  return snapshot.docs.map((doc) => doc.data());
}

async function getProductById(productId) {
  const normalizedId = Number(productId);
  const db = getFirestore();

  if (!db) {
    const store = readLocalStore();
    return (
      store.products.find((entry) => entry.id === normalizedId) || null
    );
  }

  await ensureFirestoreSeeded();
  const snapshot = await db.collection("products").doc(String(normalizedId)).get();
  return snapshot.exists ? snapshot.data() : null;
}

async function getPromoCodeByCode(code) {
  const normalizedCode = String(code || "").trim().toLowerCase();
  const db = getFirestore();

  if (!db) {
    const store = readLocalStore();
    return (
      store.promoCodes.find(
        (entry) => entry.code.toLowerCase() === normalizedCode
      ) || null
    );
  }

  await ensureFirestoreSeeded();
  const snapshot = await db.collection("promoCodes").doc(normalizedCode).get();
  return snapshot.exists ? snapshot.data() : null;
}

async function getCategories() {
  const products = await getProducts();
  return ["All", ...new Set(products.map((item) => item.category))];
}

async function getFilteredProducts({ category, query, featuredOnly }) {
  let products = await getProducts();

  if (category && category !== "all") {
    products = products.filter(
      (product) => String(product.category).trim().toLowerCase() === category
    );
  }

  if (query) {
    products = products.filter((product) => {
      const searchableText = [
        product.name,
        product.category,
        product.description
      ]
        .join(" ")
        .toLowerCase();

      return searchableText.includes(query);
    });
  }

  if (featuredOnly) {
    products = products.filter((product) => Boolean(product.featured));
  }

  return products;
}

async function getCart(userId) {
  const db = getFirestore();

  if (!db) {
    const store = readLocalStore();
    return store.carts[userId] || [];
  }

  await ensureFirestoreSeeded();
  const snapshot = await db.collection("carts").doc(userId).get();
  return snapshot.exists ? snapshot.data().items || [] : [];
}

async function saveCart(userId, items) {
  const db = getFirestore();

  if (!db) {
    const store = readLocalStore();
    store.carts[userId] = items;
    writeLocalStore(store);
    return clone(items);
  }

  await ensureFirestoreSeeded();
  await db.collection("carts").doc(userId).set({
    userId,
    items,
    updatedAt: new Date().toISOString()
  });
  return clone(items);
}

async function clearCart(userId) {
  const db = getFirestore();

  if (!db) {
    const store = readLocalStore();
    store.carts[userId] = [];
    writeLocalStore(store);
    return;
  }

  await ensureFirestoreSeeded();
  await db.collection("carts").doc(userId).set({
    userId,
    items: [],
    updatedAt: new Date().toISOString()
  });
}

async function getOrders(emailFilter) {
  const db = getFirestore();

  if (!db) {
    const store = readLocalStore();
    const orders = emailFilter
      ? store.orders.filter(
          (order) => order.customerEmail.toLowerCase() === emailFilter
        )
      : store.orders;

    return orders.sort(
      (left, right) => new Date(right.orderDate) - new Date(left.orderDate)
    );
  }

  await ensureFirestoreSeeded();
  let queryRef = db.collection("orders");
  if (emailFilter) {
    queryRef = queryRef.where("customerEmail", "==", emailFilter);
  }

  const snapshot = await queryRef.get();
  return snapshot.docs
    .map((doc) => doc.data())
    .sort((left, right) => new Date(right.orderDate) - new Date(left.orderDate));
}

async function getOrderById(orderId) {
  const db = getFirestore();

  if (!db) {
    const store = readLocalStore();
    return store.orders.find((entry) => entry.orderId === orderId) || null;
  }

  await ensureFirestoreSeeded();
  const snapshot = await db.collection("orders").doc(orderId).get();
  return snapshot.exists ? snapshot.data() : null;
}

async function createOrder(order) {
  const db = getFirestore();

  if (!db) {
    const store = readLocalStore();
    store.orders.unshift(order);
    writeLocalStore(store);
    return clone(order);
  }

  await ensureFirestoreSeeded();
  await db.collection("orders").doc(order.orderId).set(order);
  return clone(order);
}

async function updateOrderStatus(orderId, status) {
  const db = getFirestore();

  if (!db) {
    const store = readLocalStore();
    const order = store.orders.find((entry) => entry.orderId === orderId);
    if (!order) {
      return null;
    }

    order.status = status;
    writeLocalStore(store);
    return clone(order);
  }

  await ensureFirestoreSeeded();
  const orderRef = db.collection("orders").doc(orderId);
  const snapshot = await orderRef.get();
  if (!snapshot.exists) {
    return null;
  }

  await orderRef.update({ status });
  const updatedSnapshot = await orderRef.get();
  return updatedSnapshot.data();
}

module.exports = {
  clearCart,
  createOrder,
  createUser,
  ensureFirestoreSeeded,
  findUserByEmail,
  getCart,
  getCategories,
  getDataSource: () => (getFirestore() ? "firestore" : "file"),
  getFilteredProducts,
  getOrderById,
  getOrders,
  getProductById,
  getPromoCodeByCode,
  saveCart,
  updateOrderStatus
};
