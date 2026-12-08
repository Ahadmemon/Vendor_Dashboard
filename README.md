# TII Vendors Portal (Top Interiors India)

A high-performance, pixel-perfect Flutter vendor portal application designed for interior designers, architects, contractors, and suppliers to manage client enquiries, RFQs & tenders, business profiles, and quotations.

---

## 🚀 Key Features

- **Dashboard & Performance Overview**: Interactive rank score gauge, 2x2 metric overview tiles, and profile completeness checklist.
- **Customer Enquiries & Leads**: Real-time filtering, search, status updates (`New`, `Contacted`, `Quote sent`, `Converted`), private notes, and quick call/WhatsApp actions.
- **Open RFQs & Tenders**: Browse verified interior design projects and submit bids.
- **Sent Quotations**: Create and manage project quotations with live currency formatting.
- **Business Profile & Gallery**: Manage business listings, operating cities, service categories, and photo gallery.
- **Client Reviews & Ratings**: Read client feedback and post vendor replies.
- **Membership Upgrades**: Compare Free, Professional, and Premium partner tiers.
- **120Hz High Refresh Rate Support**: Native Android OS window display mode locking (`preferredDisplayModeId`) combined with Flutter `BouncingScrollPhysics` for ultra-smooth 120 FPS scrolling.

---

## 🛠️ Tech Stack & Architecture

- **Framework**: Flutter (Dart)
- **State Management**: Provider (`ChangeNotifier`)
- **UI Design System**: Material 3 with custom Teal (`#0F7F69`, `#2AB391`), Deep Teal (`#0B3D34`), and Brass/Gold (`#B07A22`) palette.
- **Architecture**: Modular Component Library (`lib/widgets/`) separating individual reusable components ([StatCard](file:///Users/abdulahadmemon/Desktop/FlutterDev/FlutterProjects/VendorTask/lib/widgets/stat_card.dart), [InquiryCard](file:///Users/abdulahadmemon/Desktop/FlutterDev/FlutterProjects/VendorTask/lib/widgets/inquiry_card.dart), [QuotationCard](file:///Users/abdulahadmemon/Desktop/FlutterDev/FlutterProjects/VendorTask/lib/widgets/quotation_card.dart), [TenderCard](file:///Users/abdulahadmemon/Desktop/FlutterDev/FlutterProjects/VendorTask/lib/widgets/tender_card.dart), [ActionButton](file:///Users/abdulahadmemon/Desktop/FlutterDev/FlutterProjects/VendorTask/lib/widgets/action_button.dart), [StatusBadge](file:///Users/abdulahadmemon/Desktop/FlutterDev/FlutterProjects/VendorTask/lib/widgets/status_badge.dart)).

---

## 📦 Project Structure

```
lib/
├── core/
│   └── theme.dart          # App theme and design tokens
├── models/                 # Data models (Vendor, Inquiry, Quotation, Review, Gallery, RFQ)
├── providers/              # State management (VendorProvider, AuthProvider)
├── screens/
│   ├── auth/               # Login and Register screens
│   └── dashboard/          # Dashboard home, inquiries, quotations, rfqs, profile, reviews
└── widgets/                # Reusable modular components
```

---

## 📱 Getting Started

### Prerequisites
- Flutter SDK (^3.13.7 or higher)
- Android Studio / VS Code
- Dart SDK

### Installation & Running

1. Clone the repository:
   ```bash
   git clone https://github.com/your-username/tii-vendors-portal.git
   cd tii-vendors-portal
   ```

2. Install dependencies:
   ```bash
   flutter pub get
   ```

3. Run static analysis & tests:
   ```bash
   flutter analyze
   flutter test
   ```

4. Run the app on a connected device or emulator:
   ```bash
   flutter run
   ```

---

## 🛡️ License

This project is proprietary and built for Top Interiors India.
