const asset = (file) => `assets/images/products/${file}`;

const sampleProducts = [
  {
    id: 1,
    name: "Casual T-Shirt",
    price: 29.99,
    imageUrl: asset("product_01.jpg"),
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
    imageUrl: asset("product_02.jpg"),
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
    imageUrl: asset("product_03.jpg"),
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
    imageUrl: asset("product_04.jpg"),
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
    imageUrl: asset("product_05.jpg"),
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
    imageUrl: asset("product_06.jpg"),
    category: "Women",
    rating: 4.9,
    reviews: 176,
    description: "Warm knit sweater with a modern relaxed silhouette.",
    featured: true,
    stock: 14
  },
  {
    id: 7,
    name: "Slim Fit Chinos",
    price: 54.99,
    imageUrl: asset("product_07.jpg"),
    category: "Men",
    rating: 4.3,
    reviews: 64,
    description: "Tailored chinos with stretch fabric for all-day comfort.",
    featured: false,
    stock: 20
  },
  {
    id: 8,
    name: "Oxford Shirt",
    price: 44.99,
    imageUrl: asset("product_08.jpg"),
    category: "Men",
    rating: 4.6,
    reviews: 112,
    description: "Crisp oxford shirt suitable for office or weekend wear.",
    featured: true,
    stock: 22
  },
  {
    id: 9,
    name: "Floral Blouse",
    price: 42.99,
    imageUrl: asset("product_09.jpg"),
    category: "Women",
    rating: 4.5,
    reviews: 98,
    description: "Light floral blouse with a relaxed feminine cut.",
    featured: true,
    stock: 17
  },
  {
    id: 10,
    name: "High-Waist Jeans",
    price: 64.99,
    imageUrl: asset("product_10.jpg"),
    category: "Women",
    rating: 4.7,
    reviews: 143,
    description: "High-waist denim with a flattering straight-leg fit.",
    featured: true,
    stock: 15
  },
  {
    id: 11,
    name: "Running Shoes",
    price: 99.99,
    imageUrl: asset("product_11.jpg"),
    category: "Shoes",
    rating: 4.8,
    reviews: 201,
    description: "Breathable running shoes with responsive cushioning.",
    featured: true,
    stock: 10
  },
  {
    id: 12,
    name: "Leather Loafers",
    price: 119.99,
    imageUrl: asset("product_12.jpg"),
    category: "Shoes",
    rating: 4.6,
    reviews: 76,
    description: "Polished leather loafers for smart casual outfits.",
    featured: false,
    stock: 8
  },
  {
    id: 13,
    name: "Silk Scarf",
    price: 34.99,
    imageUrl: asset("product_13.jpg"),
    category: "Accessories",
    rating: 4.4,
    reviews: 54,
    description: "Soft silk scarf to elevate any outfit.",
    featured: false,
    stock: 25
  },
  {
    id: 14,
    name: "Sunglasses",
    price: 49.99,
    imageUrl: asset("product_14.jpg"),
    category: "Accessories",
    rating: 4.5,
    reviews: 89,
    description: "UV-protected sunglasses with a modern frame.",
    featured: true,
    stock: 19
  },
  {
    id: 15,
    name: "Wool Coat",
    price: 149.99,
    imageUrl: asset("product_15.jpg"),
    category: "Men",
    rating: 4.9,
    reviews: 67,
    description: "Warm wool coat with a clean tailored silhouette.",
    featured: true,
    stock: 9
  },
  {
    id: 16,
    name: "Evening Gown",
    price: 129.99,
    imageUrl: asset("product_16.jpg"),
    category: "Women",
    rating: 4.8,
    reviews: 41,
    description: "Elegant evening gown for formal occasions.",
    featured: true,
    stock: 6
  },
  {
    id: 17,
    name: "Ankle Boots",
    price: 94.99,
    imageUrl: asset("product_17.jpg"),
    category: "Shoes",
    rating: 4.6,
    reviews: 118,
    description: "Versatile ankle boots with a low block heel.",
    featured: false,
    stock: 11
  },
  {
    id: 18,
    name: "Crossbody Bag",
    price: 69.99,
    imageUrl: asset("product_18.jpg"),
    category: "Accessories",
    rating: 4.7,
    reviews: 132,
    description: "Compact crossbody bag with adjustable strap.",
    featured: true,
    stock: 13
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
  initialData,
  sampleProducts
};
