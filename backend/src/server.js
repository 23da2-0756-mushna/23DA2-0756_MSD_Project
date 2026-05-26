const cors = require("cors");
const crypto = require("crypto");
const express = require("express");
const { onRequest } = require("firebase-functions/v2/https");
const store = require("./store");

const app = express();
const port = process.env.PORT || 4000;

app.use(cors());
app.use(express.json());

function sanitizeUser(user) {
  return {
    id: user.id,
    name: user.name,
    email: user.email
  };
}

function normalizeCategory(value) {
  return String(value || "").trim().toLowerCase();
}

async function calculateDiscount(subtotal, promoCode) {
  if (!promoCode) {
    return 0;
  }

  const promo = await store.getPromoCodeByCode(promoCode);
  if (!promo) {
    return 0;
  }

  if (promo.type === "percentage") {
    return Number(((subtotal * promo.value) / 100).toFixed(2));
  }

  return 0;
}

async function buildOrderItems(items) {
  if (!Array.isArray(items) || items.length === 0) {
    return null;
  }

  return Promise.all(
    items.map(async (item) => {
      const product = await store.getProductById(item.productId);

      if (!product) {
        throw new Error(`Product ${item.productId} was not found.`);
      }

      const quantity = Number(item.quantity);
      if (!Number.isInteger(quantity) || quantity <= 0) {
        throw new Error(`Invalid quantity for product ${item.productId}.`);
      }

      return {
        productId: String(product.id),
        productName: product.name,
        productImage: product.imageUrl,
        price: product.price,
        quantity,
        total: Number((product.price * quantity).toFixed(2))
      };
    })
  );
}

async function buildOrder(payload) {
  const orderItems = await buildOrderItems(payload.items);
  if (!orderItems) {
    throw new Error("At least one order item is required.");
  }

  const subtotal = Number(
    orderItems.reduce((sum, item) => sum + item.total, 0).toFixed(2)
  );
  const discount = await calculateDiscount(subtotal, payload.promoCode);
  const taxableAmount = Math.max(subtotal - discount, 0);
  const tax = Number((taxableAmount * 0.1).toFixed(2));
  const shippingCost = 0;
  const total = Number((taxableAmount + tax + shippingCost).toFixed(2));

  return {
    orderId: `ORD-${Date.now()}`,
    orderDate: new Date().toISOString(),
    items: orderItems,
    subtotal,
    discount,
    tax,
    shippingCost,
    total,
    status: "pending",
    shippingAddress: payload.shippingAddress,
    customerName: payload.customerName,
    customerEmail: String(payload.customerEmail).trim().toLowerCase(),
    customerPhone: payload.customerPhone || "",
    paymentMethod: payload.paymentMethod,
    promoCode: payload.promoCode || null,
    estimatedDelivery: new Date(
      Date.now() + 5 * 24 * 60 * 60 * 1000
    ).toISOString()
  };
}

function asyncRoute(handler) {
  return (request, response, next) => {
    Promise.resolve(handler(request, response, next)).catch(next);
  };
}

app.get(
  "/",
  asyncRoute(async (_request, response) => {
    await store.ensureFirestoreSeeded();
    response.json({
      message: "Fashion Store backend is running.",
      health: "/api/health",
      endpoints: [
        "/api/auth/login",
        "/api/auth/register",
        "/api/categories",
        "/api/products",
        "/api/cart/:userId",
        "/api/orders"
      ],
      dataSource: store.getDataSource()
    });
  })
);

app.get(
  "/api/health",
  asyncRoute(async (_request, response) => {
    await store.ensureFirestoreSeeded();
    response.json({
      status: "ok",
      service: "fashion-store-backend",
      dataSource: store.getDataSource(),
      timestamp: new Date().toISOString()
    });
  })
);

app.post(
  "/api/auth/login",
  asyncRoute(async (request, response) => {
    const { email, password } = request.body;
    if (!email || !password) {
      return response.status(400).json({
        message: "Email and password are required."
      });
    }

    const user = await store.findUserByEmail(email);
    if (!user || user.password !== password) {
      return response.status(401).json({
        message: "Invalid email or password."
      });
    }

    return response.json({
      token: crypto.randomUUID(),
      user: sanitizeUser(user)
    });
  })
);

app.post(
  "/api/auth/register",
  asyncRoute(async (request, response) => {
    const { name, email, password } = request.body;
    if (!name || !email || !password) {
      return response.status(400).json({
        message: "Name, email, and password are required."
      });
    }

    const normalizedEmail = String(email).trim().toLowerCase();
    const existingUser = await store.findUserByEmail(normalizedEmail);

    if (existingUser) {
      return response.status(409).json({
        message: "An account with this email already exists."
      });
    }

    const user = {
      id: crypto.randomUUID(),
      name,
      email: normalizedEmail,
      password
    };

    await store.createUser(user);

    return response.status(201).json({
      token: crypto.randomUUID(),
      user: sanitizeUser(user)
    });
  })
);

app.get(
  "/api/categories",
  asyncRoute(async (_request, response) => {
    const categories = await store.getCategories();
    response.json(categories);
  })
);

app.get(
  "/api/products",
  asyncRoute(async (request, response) => {
    const category = normalizeCategory(request.query.category);
    const query = String(request.query.q || "").trim().toLowerCase();
    const featuredOnly =
      String(request.query.featured || "").toLowerCase() === "true";

    const products = await store.getFilteredProducts({
      category,
      query,
      featuredOnly
    });

    response.json(products);
  })
);

app.get(
  "/api/products/:id",
  asyncRoute(async (request, response) => {
    const product = await store.getProductById(request.params.id);

    if (!product) {
      return response.status(404).json({
        message: "Product not found."
      });
    }

    return response.json(product);
  })
);

app.get(
  "/api/cart/:userId",
  asyncRoute(async (request, response) => {
    const cart = await store.getCart(request.params.userId);
    response.json(cart);
  })
);

app.put(
  "/api/cart/:userId",
  asyncRoute(async (request, response) => {
    const { items } = request.body;
    if (!Array.isArray(items)) {
      return response.status(400).json({
        message: "Cart items must be an array."
      });
    }

    const savedItems = await store.saveCart(request.params.userId, items);
    return response.json({
      message: "Cart saved successfully.",
      items: savedItems
    });
  })
);

app.delete(
  "/api/cart/:userId",
  asyncRoute(async (request, response) => {
    await store.clearCart(request.params.userId);
    return response.json({
      message: "Cart cleared successfully."
    });
  })
);

app.get(
  "/api/orders",
  asyncRoute(async (request, response) => {
    const emailFilter = String(request.query.email || "")
      .trim()
      .toLowerCase();

    const orders = await store.getOrders(emailFilter);
    response.json(orders);
  })
);

app.get(
  "/api/orders/:orderId",
  asyncRoute(async (request, response) => {
    const order = await store.getOrderById(request.params.orderId);

    if (!order) {
      return response.status(404).json({
        message: "Order not found."
      });
    }

    return response.json(order);
  })
);

app.post(
  "/api/orders",
  asyncRoute(async (request, response) => {
    const {
      customerName,
      customerEmail,
      shippingAddress,
      paymentMethod,
      items
    } = request.body;

    if (!customerName || !customerEmail || !shippingAddress || !paymentMethod) {
      return response.status(400).json({
        message:
          "customerName, customerEmail, shippingAddress, and paymentMethod are required."
      });
    }

    if (!Array.isArray(items) || items.length === 0) {
      return response.status(400).json({
        message: "At least one cart item is required."
      });
    }

    try {
      const order = await buildOrder(request.body);
      await store.createOrder(order);
      return response.status(201).json(order);
    } catch (error) {
      return response.status(400).json({
        message: error.message
      });
    }
  })
);

app.patch(
  "/api/orders/:orderId/status",
  asyncRoute(async (request, response) => {
    const validStatuses = [
      "pending",
      "confirmed",
      "processing",
      "shipped",
      "inTransit",
      "delivered"
    ];

    const { status } = request.body;
    if (!validStatuses.includes(status)) {
      return response.status(400).json({
        message: `Status must be one of: ${validStatuses.join(", ")}.`
      });
    }

    const order = await store.updateOrderStatus(request.params.orderId, status);

    if (!order) {
      return response.status(404).json({
        message: "Order not found."
      });
    }

    return response.json(order);
  })
);

app.use((request, response) => {
  response.status(404).json({
    message: `Route ${request.method} ${request.originalUrl} was not found.`
  });
});

app.use((error, _request, response, _next) => {
  console.error(error);
  response.status(500).json({
    message: "Something went wrong on the backend.",
    details: error.message
  });
});

if (require.main === module) {
  app.listen(port, () => {
    console.log(`Fashion Store backend running on http://localhost:${port}`);
  });
}

const api = onRequest({ cors: true }, app);

module.exports = {
  api,
  app
};
