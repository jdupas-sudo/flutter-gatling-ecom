# Gatling E-Commerce

A Flutter mobile app for [ecomm.gatling.io](https://ecomm.gatling.io), built with Clean Architecture and BLoC state management.

## Features

- **Home** - Hero banner, featured products grid
- **Catalog** - Paginated product listing with search
- **Product Detail** - Full product view with add-to-cart
- **Cart** - Quantity controls, swipe-to-delete, checkout
- **Auth** - Session-based login with JWT tokens

## Architecture

```
lib/
├── core/
│   ├── constants/      # API URLs, app config
│   ├── di/             # GetIt dependency injection
│   ├── error/          # Exceptions & failure types
│   ├── network/        # Dio client, interceptors, session manager
│   ├── router/         # go_router with bottom nav shell
│   └── theme/          # Material 3 theme & colors
├── features/
│   ├── auth/           # Login flow
│   ├── cart/           # Cart management
│   ├── catalog/        # Product listing & search
│   ├── home/           # Home page & hero banner
│   ├── product_detail/ # Single product view
│   └── shared/         # Reusable widgets
├── app.dart
└── main.dart
```

Each feature follows **Clean Architecture** layers:
- `data/` - Datasources, models, repository implementations
- `domain/` - Entities, repository interfaces
- `presentation/` - BLoC, pages, widgets

## Tech Stack

| Layer | Library |
|---|---|
| State management | flutter_bloc |
| Routing | go_router |
| Networking | dio |
| DI | get_it |
| Images | cached_network_image |
| Secure storage | flutter_secure_storage |

## Getting Started

```bash
# Install dependencies
flutter pub get

# Run on Chrome
flutter run -d chrome

# Run on iOS (requires Xcode)
flutter run -d ios

# Analyze
flutter analyze

# Test
flutter test
```

## API

Connects to `https://api-ecomm.gatling.io` with session-based auth and JWT tokens.

## Roadmap

- [x] Phase 1 - Foundation (theme, networking, DI, auth)
- [x] Phase 2 - Core Commerce (home, catalog, product detail, cart)
- [ ] Phase 3 - Checkout & Orders
- [ ] Phase 4 - Polish (animations, offline, accessibility)
- [ ] Phase 5 - Launch (CI/CD, store submission)
