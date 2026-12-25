# JAYTAYER V1 – Flutter starter

Flutter starter for JAYTAYER – Bip Bip, initially targeting Oujda.

## Included
- Client and driver prototype screens
- Delivery estimate: 5 DH/km, 15 DH minimum
- 20% platform / 80% driver illustrative split
- Firebase Core initialized for the Android app
- Unit tests for pricing

## Run
```bash
flutter pub get
flutter test
flutter run
```

## Status
Firebase Core is initialized using the Android project's Firebase options. Firestore, Authentication, Storage, GPS routing, live driver tracking, dispatch, push notifications, admin dashboard, security rules, and release signing are not yet implemented. The displayed distance is simulated, not GPS-derived. Server-side pricing validation is required before accepting real orders.
