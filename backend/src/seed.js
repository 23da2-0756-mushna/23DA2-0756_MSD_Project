const sampleProducts = [
  {
    id: 1,
    name: "Casual T-Shirt",
    price: 29.99,
    imageUrl:
      "https://images.unsplash.com/photo-1521572163474-6864f9cf17ab?w=500&h=500&fit=crop",
    category: "Men",
    rating: 4.5,
    reviews: 128,
    description: "Soft cotton crew-neck t-shirt built for everyday wear.",
    featured: true,
    stock: 24
  },
  {
    id: 2,
    name: "Denim Jacket",
    price: 79.99,
    imageUrl:
      "https://images.unsplash.com/photo-1495521821757-a1efb6729352?w=500&h=500&fit=crop",
    category: "Men",
    rating: 4.8,
    reviews: 95,
    description: "Classic denim jacket with a structured fit.",
    featured: true,
    stock: 16
  },
  {
    id: 3,
    name: "Summer Dress",
    price: 49.99,
    imageUrl:
      "https://images.unsplash.com/photo-1572804419368-7f92d90f7e78?w=500&h=500&fit=crop",
    category: "Women",
    rating: 4.6,
    reviews: 152,
    description: "Lightweight summer dress designed for comfort and flow.",
    featured: true,
    stock: 18
  },
  {
    id: 4,
    name: "Casual Sneakers",
    price: 89.99,
    imageUrl:
      "https://images.unsplash.com/photo-1542291026-7eec264c27ff?w=500&h=500&fit=crop",
    category: "Shoes",
    rating: 4.7,
    reviews: 210,
    description: "Street-ready sneakers with cushioned sole support.",
    featured: true,
    stock: 12
  },
  {
    id: 5,
    name: "Leather Belt",
    price: 39.99,
    imageUrl:
      "https://images.unsplash.com/photo-1553062407-98eeb64c6a62?w=500&h=500&fit=crop",
    category: "Accessories",
    rating: 4.4,
    reviews: 87,
    description: "Genuine leather belt with matte metal buckle.",
    featured: false,
    stock: 30
  },
  {
    id: 6,
    name: "Winter Sweater",
    price: 59.99,
    imageUrl:
      "https://images.unsplash.com/photo-1531746020798-e6953c6e8e04?w=500&h=500&fit=crop",
    category: "Women",
    rating: 4.9,
    reviews: 176,
    description: "Warm knit sweater with a modern relaxed silhouette.",
    featured: true,
    stock: 14
  }
];

const initialData = {
  users: [
    {
      id: "user-1",
      name: "Demo User",
      email: "demo@fashionstore.com",
      password: "password123"
    }
  ],
  products: sampleProducts,
  orders: [],
  carts: {},
  promoCodes: [
    {
      code: "STYLE10",
      type: "percentage",
      value: 10
    },
    {
      code: "FREESHIP",
      type: "shipping",
      value: 0
    }
  ]
};

module.exports = {
  initialData
};
