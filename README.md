# Fashion Store Mobile Application

A modern Flutter e-commerce application for a fashion store with product browsing, shopping cart, and advanced features.

**Course:** CIT211 - Mobile Software Development  
**Institution:** Faculty of Computing and IT  
**Assessment:** Individual Coursework - Phase 1 (UI/UX Design + Flutter Frontend)

## 📱 Application Overview

This is a customer-side fashion e-commerce mobile application built with Flutter, featuring:
- User authentication (login/registration)
- Product catalog with category filtering
- Shopping cart management
- Checkout process
- Order tracking system
- User profile management

## ✨ Key Features Implemented

### Core Features (Phase 1)
- ✅ **Authentication**: Login screen with validation
- ✅ **Home Screen**: Featured products with category filtering (All, Men, Women, Shoes, Accessories)
- ✅ **Product Listing**: Grid view of all products with images, prices, and ratings
- ✅ **Product Details**: Full product information with quantity selector
- ✅ **Shopping Cart**: Add/remove items, update quantities, persistent cart data
- ✅ **Checkout**: Form-based checkout with shipping info and payment method selection
- ✅ **User Profile**: Profile view with logout functionality

### Bonus Features (Beyond Phase 1)
- ✅ **Order Tracking**: View order status with timeline visualization
- ✅ **Order Details**: Complete order information and history
- ✅ **Order Status**: 6-stage order progression (Pending → Delivered)
- ✅ **State Management**: Provider pattern for cart and order management

## 🛠️ Technology Stack

| Component | Technology |
|-----------|------------|
| Framework | Flutter 3.x |
| Language | Dart 3.x |
| State Management | Provider 6.0.0 |
| Design Pattern | MVC/MVP |
| UI Design | Material Design 3 |
| Backend (Phase 2) | Firebase |
| Database (Phase 2) | Firestore |

## 🎨 Design System

### Color Palette

See **[docs/COLORS.md](docs/COLORS.md)** and **`lib/core/theme/app_colors.dart`**.

| Token | Hex | Role |
|-------|-----|------|
| Navy Primary | `#1A2A4E` | Theme seed, hero gradients, input focus |
| Navy Dark | `#0F1925` | Titles, dark gradients |
| Purple Text | `#2D1B2E` | App bar & product titles |
| Gold Accent | `#D4A574` | CTAs, prices, stars, progress |
| Gold Dark | `#C89850` | Gradient end with gold |
| Surface Light | `#F5F5F5` | Image placeholders |
| Text Dark / Medium | `#424242` / `#626262` | Body copy (theme) |

### Typography
- Display Large: 32px Bold
- Title Large: 20px SemiBold
- Body Large: 16px Regular
- Body Medium: 14px Regular

### Visual Elements
- Gradient backgrounds throughout
- Rounded corners (12-16px border radius)
- Box shadows for depth
- Responsive layouts with Expanded/Flexible widgets
- Icon-based form fields

## 📁 Project Structure

```
lib/
├── core/
│   ├── models/
│   │   ├── product_model.dart          # Product data model
│   ├── theme/
│   │   ├── app_colors.dart             # Brand color tokens
│   │   └── app_theme.dart              # ThemeData
│   ├── widgets/
│   │   └── product_image.dart          # Asset + network product photos
│   │   ├── cart_item_model.dart        # Cart item structure
│   │   └── order_model.dart            # Order data model
│   └── providers/
│       ├── cart_provider.dart          # Cart state management
│       └── order_provider.dart         # Order state management
├── features/
│   ├── auth/
│   │   └── login_screen.dart           # Login/Registration screen
│   ├── home/
│   │   └── home_screen.dart            # Home with categories & featured products
│   ├── product/
│   │   ├── product_list_screen.dart    # Product grid listing
│   │   └── product_detail_screen.dart  # Product details view
│   ├── cart/
│   │   └── cart_screen.dart            # Shopping cart management
│   ├── checkout/
│   │   └── checkout_screen.dart        # Checkout form
│   ├── profile/
│   │   └── profile_screen.dart         # User profile
│   └── orders/
│       ├── track_orders_screen.dart    # Order tracking list
│       └── order_detail_screen.dart    # Order details view
├── routes/
│   └── app_routes.dart                 # Navigation routes
└── main.dart                            # App entry point & theme config
```

## 🚀 Getting Started

### Prerequisites
- Flutter SDK (3.11.1 or higher)
- Dart SDK (3.11.1 or higher)
- Android Studio / Xcode (for emulator)
- Git

### Installation

1. **Clone the repository**
   ```bash
   git clone <repository-url>
   cd fashion_store_app
   ```

2. **Install dependencies**
   ```bash
   flutter pub get
   ```

3. **Run the application**
   ```bash
   flutter run
   ```

4. **Build APK (Android)**
   ```bash
   flutter build apk --release
   ```

5. **Build IPA (iOS)**
   ```bash
   flutter build ios --release
   ```

## Firebase Backend Setup

The repository now includes Firebase CLI files for deploying `backend/` as
Cloud Functions with Firestore.

1. Create a Firebase project in the Firebase Console, because your current CLI
   account does not have one yet.
2. From the repo root, connect this repo to that project:
   ```bash
   firebase use --add
   ```
3. Install backend dependencies:
   ```bash
   cd backend
   npm install
   ```
4. Deploy the backend:
   ```bash
   cd ..
   firebase deploy --only functions,firestore
   ```

For local backend development without Firebase deployment:

```bash
cd backend
npm run dev
```

## 📋 Sample Data

The application comes with 6 pre-loaded sample products:
1. Casual T-Shirt ($29.99) - Men's, 4.5★
2. Denim Jacket ($79.99) - Men's, 4.8★
3. Summer Dress ($49.99) - Women's, 4.6★
4. Casual Sneakers ($89.99) - Shoes, 4.7★
5. Leather Belt ($39.99) - Accessories, 4.4★
6. Winter Sweater ($59.99) - Women's, 4.9★

Product images are fetched from Unsplash URLs (no local assets required).

## 🧪 Testing

Navigate through the app using these flows:

### Basic User Flow
1. Login screen → Home
2. Browse categories
3. Click product → Product Detail
4. Add to cart → View cart
5. Proceed to Checkout
6. View profile/logout

### Track Orders Flow
1. After placing an order (checkout)
2. Tap shipping icon on home
3. View order list with status
4. Tap order → See detailed timeline

## 📱 Supported Platforms

- ✅ Android 6.0+ (API 21+)
- ✅ iOS 11.0+
- ✅ Web (Flutter Web)

## 🔐 Security Considerations

**Phase 1**: This version uses local state management with no backend.

**Phase 2 (Upcoming)**: Will include:
- Firebase Authentication (secure login)
- Firestore encryption
- API rate limiting
- Secure payment integration

## 📈 Performance Optimizations

- ConsumerWidget for efficient state rebuilds
- Lazy loading of product images
- Responsive layouts prevent unnecessary builds
- Provider pattern prevents widget rebuilds

## 🐛 Known Limitations (Phase 1)

- No persistent storage (cart/orders reset on app restart)
- No actual payment processing
- No backend authentication
- Sample data only (no database)

## 🔮 Phase 2 Roadmap

- [ ] Firebase Authentication
- [ ] Firestore Database
- [ ] Firebase Storage for images
- [ ] Real payment gateway (Stripe/PayPal)
- [ ] Push notifications
- [ ] User reviews and ratings
- [ ] Wishlist feature
- [ ] Dark mode support
- [ ] Multi-language support

## 📚 Code Quality

- Clean Architecture (MVC pattern)
- Proper separation of concerns
- DRY principles applied
- Consistent naming conventions
- Error handling and validation
- Responsive design principles
- Comments on complex logic

## 📄 License

This project is part of academic coursework. All rights reserved for educational purposes.

## 👨‍💻 Author

**Student**: [Your Name]  
**Student ID**: [Your ID]  
**Submission Date**: April 2026

## 📞 Support

For issues or questions about the implementation, contact your course instructor.

---

**Last Updated**: April 11, 2026  
**Version**: 1.0.0
