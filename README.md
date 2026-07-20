# Navya Dairy — Flutter app

Dairy management app: milk collection (farmer-wise), customers & delivery, billing & payments, inventory, aur reports.

## APK banane ke steps

**1. Flutter install karein** (agar pehle se nahi hai)
https://docs.flutter.dev/get-started/install se apne OS (Windows/Mac/Linux) ke liye install karein.

Terminal mein check karein:
```
flutter doctor
```
Isse Android toolchain, Android Studio, licenses waghera ka status pata chalega — jo bhi cross (X) dikhe use fix kar lein (`flutter doctor` khud hi steps bata deta hai).

**2. Project folder mein jaayein**
```
cd navya_dairy
```

**3. Dependencies install karein**
```
flutter pub get
```

**4. APK banayein**
```
flutter build apk --release
```

APK yahan milegi:
```
build/app/outputs/flutter-apk/app-release.apk
```

Ye file seedha apne Android phone par bhej kar install kar sakte hain (Settings > install from unknown sources allow karna padega), ya `flutter install` command se USB-connected phone par directly install kar sakte hain.

**Quick testing ke liye** (APK banaye bina, emulator/phone par live chalane ke liye):
```
flutter run
```

## Project structure
```
lib/
  main.dart              — app entry point
  theme.dart              — colors, fonts, component theme
  app_state.dart          — sample data + app state (Provider)
  models/models.dart      — Farmer, Customer, Invoice, Collection, Inventory models
  screens/
    home_screen.dart
    collection_screen.dart
    customers_screen.dart
    billing_screen.dart
    reports_screen.dart
  widgets/
    metric_card.dart
    status_badge.dart
```

## Abhi sample/dummy data use ho raha hai
Farmers, customers, invoices sab abhi hardcoded hain (`app_state.dart` mein) taaki app turant chal sake. Real use ke liye aage ye karna hoga:
- Backend/database jodna (Firebase ya apna REST API) — filhaal `sqflite` dependency already add hai local storage ke liye
- Login/authentication add karna
- Real payment gateway (Razorpay/UPI) jodna billing ke liye

Ye sab agla step hai jab basic app APK bana kar test kar lein.
