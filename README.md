# 🌯 Helly & Chilly — Premium Food Ordering App

A production-ready Flutter food ordering app for **Helly & Chilly Cafe, Mahabubnagar**.

## ✨ Features

- **Splash Screen** — Animated logo with pulsing glow & staggered text
- **Login Screen** — Mobile OTP login (demo: use `+91 XXXXXXXXXX`, OTP: `1234`)
- **Home Screen** — Auto-scrolling promo banners, categories, popular items, search
- **Category Screens** — Filtered food items per category with gradient header
- **Product Detail** — Large image, description, rating, quantity controls
- **Cart** — Full cart with quantity management, bill breakdown, free delivery tracker
- **Checkout** — Address editing, COD / Online payment selection
- **Order Success** — Animated checkmark, order ID, estimated delivery
- **My Orders** — Active / Past order tabs with live status progress bar
- **Profile** — User stats, account management, logout

## 🍽️ Menu Categories
- Shawarma (5 items) · Burgers (3) · Pizza (2) · Sandwiches · Coffee (2) · Shakes (2) · Mocktails (2)

## 🎨 Design
- **Theme**: Dark with Orange-Red (`#FF4500`) accents
- **Font**: Google Fonts — Poppins
- **Style**: Material 3, Premium UI, Glassmorphism-inspired cards
- **Animations**: `flutter_animate` — slide, fade, scale, elastic transitions

## 🚀 Getting Started

### Prerequisites
- Flutter SDK ≥ 3.0.0
- Android Studio or VS Code with Flutter extension

### Run the app
```bash
flutter pub get
flutter run
```

### Build APK
```bash
flutter build apk --release
```

## 📁 Project Structure
```
lib/
├── main.dart               # Entry point
├── app.dart                # Root app with MaterialApp
├── core/
│   ├── constants/          # Colors, strings, theme
│   └── utils/              # Extensions
├── data/
│   └── menu_data.dart      # All demo menu items & categories
├── models/                 # FoodItem, CartItem, Order, Category
├── providers/              # CartProvider, OrderProvider (Provider pattern)
├── screens/
│   ├── splash/
│   ├── auth/               # Login, OTP
│   ├── home/               # Home + widgets (banner, category, food card)
│   ├── category/
│   ├── product/
│   ├── cart/
│   ├── checkout/
│   ├── order_success/
│   ├── orders/
│   └── profile/
└── widgets/
    └── food_image_placeholder.dart
```

## 🔑 Demo Credentials
| Field | Value |
|-------|-------|
| Mobile | Any 10-digit number |
| OTP | `1234` |

## 📦 Dependencies
| Package | Purpose |
|---------|---------|
| `provider` | State management |
| `google_fonts` | Poppins typography |
| `flutter_animate` | Rich micro-animations |
| `smooth_page_indicator` | Banner dot indicator |
| `shared_preferences` | Local storage |
| `intl` | Formatting |

---
Made with ❤️ in Mahabubnagar
