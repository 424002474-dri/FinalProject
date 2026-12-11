# PetPal 🐾

PetPal is a Flutter mobile app for ordering pet food, toys, supplements, and other
pet items for delivery in Metro Manila. It tracks orders (To Pay, To Ship, To Receive)
and has a calendar that reminds you when to buy again.

## Features
- Login with a +63 phone number or Google / Facebook / Apple buttons (UI only)
- "Remember me" for 30 days
- Home: search, four categories (Food, Toys, Supplements, Items), and 4 featured products (each category page also shows 4 products)
- Explore: delivery area picker and buyer posts with ratings and their thoughts about the product ("For You" = newest, "Top Post" = most liked)
- Cart and checkout
- Activity: active orders and the Active History page
- Me: profile, settings, cart, messages, To Pay / To Ship / To Receive and the restock Calendar
- Data (orders, reminders, profile) saved on the device

## Tech
Flutter, Dart, `provider` (state management), `shared_preferences` (local storage),
`table_calendar` (calendar).

## How to run
1. Install [Flutter](https://docs.flutter.dev/get-started/install).
2. Clone this repo and open the folder in a terminal.
3. Generate the platform folders (Android/iOS) once:
   ```
   flutter create --project-name petpal .
   ```
4. Install packages and run:
   ```
   flutter pub get
   flutter run
   ```

## Notes
- This is a school project: products are built in, and payment / shipping steps are
  simulated with buttons on each order. There is no real backend.
- No passwords, API keys, or private credentials are stored in this repository.
