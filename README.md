# SwiftShop

A premium electronics e-commerce app built with Flutter, featuring glassmorphism UI, Hero animations, and persistent cart management with Riverpod.

---

## Features

- **Glassmorphism UI** -- Frosted glass containers and translucent surfaces for a modern, premium look
- **Hero Animations** -- Smooth shared-element transitions between product listings and detail pages
- **Riverpod State Management** -- Scalable, testable state management across the entire app
- **Persistent Cart** -- Add, remove, and update quantities with a cart that survives navigation
- **Mock Stripe Checkout** -- Simulated payment flow for a realistic checkout experience
- **Category Filtering** -- Browse products by category with a single tap
- **Search** -- Quickly find products by name or keyword
- **Product Details** -- Rich detail pages with images, descriptions, pricing, and add-to-cart actions

## Tech Stack

| Technology             | Purpose                          |
| ---------------------- | -------------------------------- |
| **Flutter**            | Cross-platform UI framework      |
| **Riverpod**           | Reactive state management        |
| **Google Fonts**       | Beautiful, consistent typography |
| **Cached Network Image** | Efficient image loading & caching |
| **Shimmer**            | Loading placeholder animations   |

## Screenshots

> _Screenshots coming soon._

## Getting Started

### Prerequisites

- Flutter SDK (>= 3.9.0)
- Dart SDK (bundled with Flutter)

### Installation

```bash
# Clone the repository
git clone https://github.com/azharnaeem76/swiftshop.git
cd swiftshop

# Install dependencies
flutter pub get

# Run the app
flutter run
```

## Folder Structure

```
lib/
 |- data/
 |   |- mock_products.dart        # Sample product data
 |- models/
 |   |- cart_item.dart            # Cart item model
 |   |- product.dart              # Product model
 |- providers/
 |   |- cart_provider.dart        # Cart state management
 |   |- products_provider.dart    # Product listing & filtering
 |- screens/
 |   |- cart_screen.dart          # Shopping cart view
 |   |- checkout_screen.dart      # Mock Stripe checkout flow
 |   |- home_screen.dart          # Main product listing
 |   |- product_detail_screen.dart # Product detail with Hero animation
 |- widgets/
 |   |- cart_badge.dart           # Cart icon with item count badge
 |   |- glass_container.dart      # Glassmorphism container widget
 |   |- product_card.dart         # Product card with glass effect
 |- main.dart                     # App entry point
```

## Author

**Azhar Naeem**
Email: azharnaeem6679@gmail.com
GitHub: [@azharnaeem76](https://github.com/azharnaeem76)

## License

This project is for portfolio and demonstration purposes.
