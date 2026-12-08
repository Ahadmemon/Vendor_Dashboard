# TII Vendors Portal (Top Interiors India)

A high-performance, pixel-perfect Flutter vendor portal application designed for interior designers, architects, contractors, and suppliers to manage client enquiries, RFQs & tenders, business profiles, and quotations.

---

## 📱 App UI Walkthrough & Architecture Flow

```
┌─────────────────────────────────────────────────────────┐
│  TII Vendors Portal Architecture & Navigation Flow      │
└─────────────────────────────────────────────────────────┘
          │
          ├─► [ 1. Login / Register Screen ]
          │     └─► Authentication & Onboarding
          │
          └─► [ 2. Main Shell (5-Tab Bottom Navigation) ]
                ├─► ⌂ Home Dashboard (Rank score, metrics, charts, checklist)
                ├─► ✉ Enquiries & Leads (Status filters, search, notes, call/WA)
                ├─► ▤ Business Profile (Hero banner, avatar, gallery, reviews)
                ├─► ◔ Insights (7D/30D/90D charts, traffic visitor sources)
                └─► ≡ More (Membership plans, notifications, settings, logout)
```

---

## 🎨 Design System & Color Palette

- **Primary Teal**: `#0F7F69` / `#2AB391`
- **Deep Teal**: `#0B3D34`
- **Brass / Gold Accent**: `#B07A22` (Soft: `#F7ECD6`)
- **Background**: Mint Grey `#F1F5F3` (Light) / Dark `#0D1715` (Dark)
- **Card Surface**: Pure White `#FFFFFF` / Dark `#15231F`
- **Typography**: Manrope / Rubik sans-serif

---

## 🧩 Modular Component Library (`lib/widgets/`)

- **[StatCard](file:///Users/abdulahadmemon/Desktop/FlutterDev/FlutterProjects/VendorTask/lib/widgets/stat_card.dart)**: Metric overview card with icon, dynamic color, and overflow protection.
- **[ActionButton](file:///Users/abdulahadmemon/Desktop/FlutterDev/FlutterProjects/VendorTask/lib/widgets/action_button.dart)**: Quick action grid button.
- **[InquiryCard](file:///Users/abdulahadmemon/Desktop/FlutterDev/FlutterProjects/VendorTask/lib/widgets/inquiry_card.dart)**: Customer enquiry card with status badge and budget range.
- **[QuotationCard](file:///Users/abdulahadmemon/Desktop/FlutterDev/FlutterProjects/VendorTask/lib/widgets/quotation_card.dart)**: Sent quotation card with currency formatting (`₹`).
- **[TenderCard](file:///Users/abdulahadmemon/Desktop/FlutterDev/FlutterProjects/VendorTask/lib/widgets/tender_card.dart)**: Open RFQ and tender card with deadline and apply action.
- **[StatusBadge](file:///Users/abdulahadmemon/Desktop/FlutterDev/FlutterProjects/VendorTask/lib/widgets/status_badge.dart)**: Color-coded status chip (`New`, `Contacted`, `Quote sent`, `Converted`, `Approved`).
- **[WelcomeBanner](file:///Users/abdulahadmemon/Desktop/FlutterDev/FlutterProjects/VendorTask/lib/widgets/welcome_banner.dart)**: Vendor greeting banner with membership tier & city.
- **[SectionHeader](file:///Users/abdulahadmemon/Desktop/FlutterDev/FlutterProjects/VendorTask/lib/widgets/section_header.dart)**: Header bar with title and action button.
- **[AnimatedSection](file:///Users/abdulahadmemon/Desktop/FlutterDev/FlutterProjects/VendorTask/lib/widgets/animated_section.dart)**: Smooth entrance animation wrapper using `TweenAnimationBuilder`.

---

## 📸 App Screenshots

![Dashboard Home Screen](assets/screenshots/dashboard.png)
![Enquiries & Leads Screen](assets/screenshots/enquiries.png)
![Business Profile Screen](assets/screenshots/profile.png)
![Insights & Analytics Screen](assets/screenshots/insights.png)
![Membership Plans Screen](assets/screenshots/plans.png)
![Photo Gallery Screen](assets/screenshots/gallery.png)

---

## 🛠️ Tech Stack & Architecture

- **Framework**: Flutter (Dart 3.13+)
- **State Management**: Provider (`ChangeNotifier`)
- **High Refresh Rate**: Native Android `preferredDisplayModeId` in `MainActivity.kt` locking display to max hardware refresh rate (90Hz / 120Hz / 144Hz) combined with Flutter `BouncingScrollPhysics`.
- **Testing**: Unit and widget tests verified (`flutter test` -> All tests passed!).

---

## 📦 Getting Started & Installation

1. Clone the repository:
   ```bash
   git clone https://github.com/your-username/tii-vendors-portal.git
   cd tii-vendors-portal
   ```

2. Get dependencies:
   ```bash
   flutter pub get
   ```

3. Run analysis and tests:
   ```bash
   flutter analyze
   flutter test
   ```

4. Run the app:
   ```bash
   flutter run
   ```

---

## 🛡️ License

Proprietary © Top Interiors India. All rights reserved.
