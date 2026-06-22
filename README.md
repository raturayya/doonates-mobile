# Doonates Mobile App - Recipient Role

Mobile application untuk penerima donasi (Social Institution) menggunakan Flutter.

## Fitur

### Authentication
- ✅ Login
- ✅ Register sebagai organisasi penerima
- ✅ Form validasi

### Request Donasi
- ✅ Browse available donations
- ✅ Search & filter donasi
- ✅ Request donasi dari organisasi donor
- ✅ Lihat detail donasi

### Tracking
- ✅ Track status request (Pending, Approved, Rejected, Completed)
- ✅ History donasi yang diterima
- ✅ Detail tracking dengan timeline

### Profile
- ✅ Lihat & edit profile organisasi
- ✅ Informasi kontak
- ✅ Status verifikasi

## Struktur Project

```
lib/
├── main.dart
├── models/
│   ├── donation.dart
│   ├── request.dart
│   └── organization.dart
├── screens/
│   ├── auth/
│   │   ├── login_screen.dart
│   │   └── register_screen.dart
│   ├── home/
│   │   └── home_screen.dart
│   ├── donations/
│   │   ├── donations_list_screen.dart
│   │   └── donation_detail_screen.dart
│   ├── tracking/
│   │   ├── tracking_screen.dart
│   │   └── request_detail_screen.dart
│   └── profile/
│       ├── profile_screen.dart
│       └── edit_profile_screen.dart
├── widgets/
│   ├── custom_button.dart
│   ├── custom_text_field.dart
│   ├── donation_card.dart
│   ├── request_card.dart
│   └── status_badge.dart
└── constants/
    ├── colors.dart
    └── theme.dart
```

## Setup

### 1. Create Flutter Project

```bash
flutter create doonates_mobile
cd doonates_mobile
```

### 2. Add Dependencies

Update `pubspec.yaml`:

```yaml
dependencies:
  flutter:
    sdk: flutter
  cupertino_icons: ^1.0.2
  google_fonts: ^6.1.0
  intl: ^0.18.1
  provider: ^6.1.1
  http: ^1.1.0
```

### 3. Install Dependencies

```bash
flutter pub get
```

### 4. Copy Files

Copy semua file dari folder `flutter-mobile/lib/` ke project Flutter Anda.

### 5. Run App

```bash
flutter run
```

## Design System

### Colors
- **Primary Green**: `#2E7D32`
- **Light Green**: `#4CAF50`
- **Dark Green**: `#1B5E20`
- **Background**: `#F5F5F5`

### Typography
- **Font**: DM Sans (via Google Fonts)

### Components
- Custom buttons dengan primary green
- Text fields dengan border radius 12px
- Cards dengan shadow dan border radius 16px
- Status badges untuk tracking

## API Integration

Ganti endpoint di setiap screen dengan API Laravel Anda:

```dart
// Example
final response = await http.get(
  Uri.parse('https://your-api.com/api/donations'),
  headers: {'Authorization': 'Bearer $token'},
);
```

## Screenshots

- Login/Register dengan logo Doonates
- Home screen dengan statistics
- Browse donations dengan search & filter
- Tracking dengan timeline status
- Profile management

## Notes

- Semua data saat ini menggunakan mock/dummy data
- Implementasikan state management (Provider/Bloc) untuk production
- Tambahkan error handling dan loading states
- Integrasikan dengan backend API Laravel
- Implementasikan token-based authentication
