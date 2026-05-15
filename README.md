# MOSPL Flutter E-Commerce App

MOSPL is a premium AI-integrated leather products e-commerce Flutter app scaffold for onlinemadras.com. It uses Provider state management, Firebase-ready services, Firestore/Storage security rules, Razorpay test-payment placeholders, CachedNetworkImage product cards, shimmer loading states, and fl_chart admin analytics screens.

## Highlights

- 84 mobile screens covering authentication, catalog, cart, checkout, orders, profile/settings, Jenny AI chatbot, support/legal, and admin operations.
- Firebase-ready collections: users, admins, products, categories, carts, wishlists, orders, addresses, payments, reviews, notifications, and chatbot_messages.
- Rule-based local Jenny AI service prepared for future OpenAI/Gemini integration.
- Dummy MOSPL leather catalog data is included so the UI can run before Firebase is configured.
- All visible product pricing is formatted in Indian Rupees.

## Run

```bash
flutter pub get
flutter run
```

Add Firebase platform configuration files before using live Authentication, Firestore, Storage, or FCM. The app starts with dummy data if Firebase initialization is not configured.
