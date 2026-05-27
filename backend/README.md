# Fashion Store Backend

REST API for the Flutter `fashion_store_app`, now prepared for both:

- local development with file storage in `backend/data/db.json`
- Firebase Functions deployment with Firestore persistence

## What it includes

- Demo auth endpoints for login and registration
- Product catalog endpoints with category and search filters
- Cart save/load endpoints
- Order creation, listing, lookup, and status update
- Automatic Firestore seeding of demo products, promo codes, and one demo user

## Local run

```bash
cd backend
npm install
npm run dev
```

The API runs on `http://localhost:4000` by default and uses file storage locally.

## Firebase run

From the repo root:

```bash
firebase use --add
firebase deploy --only functions,firestore
```

The deployed backend is exposed as a single HTTPS function named `api`.

If you want to seed Firestore manually before deploy or emulator testing:

```bash
cd backend
npm install
npm run seed:firestore
```

## Demo login

```json
{
  "email": "demo@fashionstore.com",
  "password": "password123"
}
```

## Main endpoints

- `GET /api/health`
- `POST /api/auth/login`
- `POST /api/auth/register`
- `GET /api/categories`
- `GET /api/products`
- `GET /api/products/:id`
- `GET /api/cart/:userId`
- `PUT /api/cart/:userId`
- `DELETE /api/cart/:userId`
- `GET /api/orders`
- `GET /api/orders/:orderId`
- `POST /api/orders`
- `PATCH /api/orders/:orderId/status`

## Example order payload

```json
{
  "customerName": "Jane Doe",
  "customerEmail": "jane@example.com",
  "customerPhone": "+94 77 123 4567",
  "shippingAddress": "12 Main Street, Colombo 05, 00500",
  "paymentMethod": "Credit Card",
  "promoCode": "STYLE10",
  "items": [
    {
      "productId": 1,
      "quantity": 2
    },
    {
      "productId": 4,
      "quantity": 1
    }
  ]
}
```

## Notes

- This is a practical starter backend, not a production-secure auth system.
- Passwords are still stored in plain text for demo simplicity and should be replaced with hashing before real deployment.
- The Flutter app still needs API integration on the UI side; this backend work prepares the server and deployment path first.
