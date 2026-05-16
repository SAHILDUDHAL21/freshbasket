# FreshBasket 🛒

FreshBasket is a modern, full-featured Grocery Shopping Mobile Application built with Flutter. It features a beautiful UI inspired by Blinkit, Zepto, and Instamart with a premium green, white, and orange color palette.

## 🌟 Features
- **Clean Architecture:** Modular folder structure (core, data, presentation, providers).
- **10+ Screens:** Launch, Register, Login, Forgot Password, Dashboard, Payment, Order Details, History, Live Order Tracking, Offers.
- **State Management:** Uses `Provider` for reactive state management (Cart implementation included).
- **Modern UI/UX:** Material 3 design, smooth animations, gradient buttons, hero transitions, Lottie support.
- **Responsive & Cross-Platform:** Works seamlessly on Android and iOS devices.

## 🚀 Getting Started

### Prerequisites
- Flutter SDK (latest stable version)
- Dart SDK
- Android Studio / Xcode

### Installation
1. Clone the repository or navigate to the project directory:
   ```bash
   cd freshbasket
   ```
2. Get the required dependencies:
   ```bash
   flutter pub get
   ```
3. Run the application:
   ```bash
   flutter run
   ```

### 📁 Project Structure
```
lib/
 ┣ core/
 ┃ ┣ constants/ (colors, themes)
 ┃ ┣ routes/ (app navigation)
 ┃ ┗ theme/ (Material 3 AppTheme)
 ┣ data/
 ┃ ┣ models/ (ProductModel)
 ┃ ┗ dummy_data/ (Mock API Data)
 ┣ presentation/
 ┃ ┣ screens/ (10 Screens grouped by feature)
 ┃ ┗ widgets/ (Reusable components like ProductCard, CustomButton)
 ┣ providers/ (CartProvider)
 ┗ main.dart
```

### 📦 Dependencies Used
- `provider`: State Management
- `shared_preferences`: Local Storage
- `google_fonts`: Custom Typography (Inter)
- `lottie`: High-quality Animations
- `cupertino_icons`: iOS style icons

## 🛠 Next Steps
- Integrate Firebase Authentication (Login/Register Screens are ready for integration).
- Connect REST APIs using `http` or `dio` packages.
- Add real Google Maps API key to the Live Order Tracking screen.
- Implement a real Payment Gateway (Stripe / Razorpay).
# freshbasket
