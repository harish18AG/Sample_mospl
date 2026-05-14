# MOSPL — Premium Leather E-Commerce App

MOSPL is a production-oriented Flutter, Firebase, Node.js, and AI-ready mobile commerce application for premium leather products by **onlinemadras.com**.

## What is included

- Flutter Material 3 mobile frontend with Provider state management, luxury warm-beige design system, responsive screens, reusable widgets, dark/light themes, and route-based architecture.
- 85+ registered app screens covering authentication, onboarding, shopping, checkout, orders, settings, support, admin dashboard, analytics, and AI modules.
- Node.js Express REST backend with JWT authentication, role-based admin access, validation, secure middleware, product APIs, cart/wishlist/order placeholders, analytics, tracking, and AI recommendation/chat endpoints.
- Firebase-ready architecture with Firestore schema, security rules, Firebase Admin SDK initialization, and seed JSON product/category data.
- 120 realistic dummy leather products across 10 categories, each with Indian rupee pricing, offer price, discount, images, ratings, stock, colors, sizes, reviews, and delivery details.

## Folder structure

```text
lib/
  core/ models/ services/ providers/ repositories/ screens/ widgets/ routes/
  constants/ utils/ themes/ animations/ admin/ ai/ settings/
backend/
  src/middleware src/routes src/services src/data
firebase/
  firestore_schema.md firestore.rules
scripts/
  generate_seed_data.js
```

## Flutter setup

1. Install the latest stable Flutter SDK and Android Studio.
2. From this repository, run `flutter pub get`.
3. If Android platform files are missing in your clone, run `flutter create --platforms=android .` once; the `lib/` and `pubspec.yaml` application code is already provided.
4. Start the backend with the commands below.
5. Run the Android app with:

```bash
flutter run --dart-define=MOSPL_API_BASE_URL=http://10.0.2.2:8080/api
```

## Backend setup

```bash
cd backend
cp .env.example .env
npm install
npm start
```

Health check: `GET http://localhost:8080/health`

Important API examples:

- `POST /api/auth/login`
- `GET /api/products`
- `GET /api/categories`
- `GET /api/ai/recommendations/demo-user`
- `POST /api/ai/chat`
- `GET /api/admin/dashboard` with an admin JWT

## Firebase setup

1. Create a Firebase project and Android app.
2. Add `google-services.json` under `android/app/` after generating Android platform files.
3. Enable Firebase Authentication providers: Email/Password, Phone, Google, and any MFA settings required by the production project.
4. Create Firestore and Firebase Storage.
5. Publish `firebase/firestore.rules` in the Firebase console or with Firebase CLI.
6. Use `firebase/firestore_schema.md` as the collection design guide.
7. For the Node backend, put the service account JSON into `FIREBASE_SERVICE_ACCOUNT_JSON` or configure ADC in the hosting environment.

## Seed data

Regenerate deterministic product/category JSON with:

```bash
node scripts/generate_seed_data.js
```

The generated files are consumed by the backend from `backend/src/data/products.json` and `backend/src/data/categories.json`.

## Architecture notes

- Flutter uses `AppState` as a Provider-backed facade; repositories can be added behind services as integrations mature.
- `screenCatalog` registers the required mobile, settings, AI, support, order, and admin screens with consistent premium UI placeholders that are designed for incremental production expansion.
- Backend routes are intentionally modular and protected with JWT middleware and `requireRole('admin')` for privileged dashboards and analytics.
- AI endpoints are provider-agnostic placeholders; they can be wired to OpenAI, Vertex AI, Firebase Genkit, or an in-house recommendation pipeline without changing Flutter navigation.
