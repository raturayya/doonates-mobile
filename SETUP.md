# Doonates Mobile App - Setup Guide

## Quick Start

### 1. Create Flutter Project

```bash
flutter create doonates_mobile
cd doonates_mobile
```

### 2. Replace Files

Copy semua file dari `flutter-mobile/lib/` ke project Flutter Anda:

```bash
# Delete default files
rm lib/main.dart

# Copy new files
cp -r flutter-mobile/lib/* <your-project>/lib/
cp flutter-mobile/pubspec.yaml <your-project>/
```

### 3. Install Dependencies

```bash
flutter pub get
```

### 4. Run App

```bash
# iOS Simulator
flutter run -d ios

# Android Emulator
flutter run -d android

# Chrome (Web)
flutter run -d chrome
```

## Project Structure

```
lib/
├── main.dart                    # App entry point
├── constants/
│   └── colors.dart             # App color scheme
├── models/
│   ├── donation.dart           # Donation data model
│   └── request.dart            # Request data model
├── widgets/
│   ├── custom_button.dart      # Reusable button widget
│   ├── donation_card.dart      # Donation card widget
│   └── status_badge.dart       # Status badge widget
└── screens/
    ├── auth/
    │   ├── login_screen.dart   # Login page
    │   └── register_screen.dart # Register page
    ├── home/
    │   └── home_screen.dart    # Main dashboard
    ├── donations/
    │   ├── donations_list_screen.dart   # Browse donations
    │   └── donation_detail_screen.dart  # Donation details
    ├── tracking/
    │   ├── tracking_screen.dart         # Track requests
    │   └── request_detail_screen.dart   # Request details
    └── profile/
        ├── profile_screen.dart          # View profile
        └── edit_profile_screen.dart     # Edit profile
```

## Features Implemented

### ✅ Authentication
- Login with email & password
- Register as recipient organization
- Form validation
- Success/error handling

### ✅ Browse Donations
- View all available donations
- Search donations by name
- Filter by category (Vegetables, Fruits, etc.)
- View donation details
- Request donations

### ✅ Track Requests
- View all requests with tabs (All, Pending, Approved, Completed)
- Status timeline visualization
- Request details with message
- Real-time status updates

### ✅ Profile Management
- View organization profile
- Edit profile information
- Statistics (Total Requests, Completed)
- Settings & logout

## Design System

### Colors

```dart
Primary Green: #2E7D32
Light Green: #4CAF50
Dark Green: #1B5E20
Background: #F5F5F5
```

### Typography

- **Font**: DM Sans (via Google Fonts)
- **Sizes**: 12, 14, 16, 20, 24px
- **Weights**: 400 (normal), 600 (semibold), 700 (bold)

### Components

- **Cards**: 16px border radius, subtle shadow
- **Buttons**: 12px border radius, primary green
- **Badges**: Rounded, colored by status
- **Forms**: 12px border radius, focus ring

## API Integration

### Setup HTTP Client

```dart
import 'package:http/http.dart' as http;
import 'dart:convert';

class ApiService {
  static const String baseUrl = 'https://your-api.com/api';
  
  static Future<List<Donation>> getDonations() async {
    final response = await http.get(
      Uri.parse('$baseUrl/donations'),
      headers: {
        'Authorization': 'Bearer YOUR_TOKEN',
        'Content-Type': 'application/json',
      },
    );
    
    if (response.statusCode == 200) {
      final List data = json.decode(response.body);
      return data.map((json) => Donation.fromJson(json)).toList();
    } else {
      throw Exception('Failed to load donations');
    }
  }
}
```

### Update Screens

Replace mock data dengan API calls:

```dart
// In donations_list_screen.dart
@override
void initState() {
  super.initState();
  _loadDonations();
}

Future<void> _loadDonations() async {
  try {
    final donations = await ApiService.getDonations();
    setState(() {
      _donations = donations;
    });
  } catch (e) {
    // Handle error
  }
}
```

## State Management (Optional)

### Using Provider

1. Install: `flutter pub add provider`

2. Create Provider:

```dart
class DonationProvider extends ChangeNotifier {
  List<Donation> _donations = [];
  
  List<Donation> get donations => _donations;
  
  Future<void> loadDonations() async {
    _donations = await ApiService.getDonations();
    notifyListeners();
  }
}
```

3. Wrap App:

```dart
void main() {
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => DonationProvider()),
      ],
      child: const DoonatesApp(),
    ),
  );
}
```

## Testing

### Run Tests

```bash
flutter test
```

### Add Tests

```dart
// test/widget_test.dart
void main() {
  testWidgets('Login screen test', (WidgetTester tester) async {
    await tester.pumpWidget(const MaterialApp(home: LoginScreen()));
    
    expect(find.text('Welcome Back'), findsOneWidget);
    expect(find.byType(TextFormField), findsNWidgets(2));
  });
}
```

## Build for Production

### Android APK

```bash
flutter build apk --release
```

### iOS

```bash
flutter build ios --release
```

### Web

```bash
flutter build web --release
```

## Troubleshooting

### Google Fonts Not Loading

Ensure internet connection or download fonts locally:

```yaml
# pubspec.yaml
flutter:
  fonts:
    - family: DMSans
      fonts:
        - asset: fonts/DMSans-Regular.ttf
        - asset: fonts/DMSans-Bold.ttf
          weight: 700
```

### API CORS Issues

Add CORS headers di Laravel backend:

```php
// In Laravel app/Http/Middleware/Cors.php
return [
    'paths' => ['api/*'],
    'allowed_origins' => ['*'],
    'allowed_methods' => ['*'],
];
```

## Next Steps

1. ✅ Integrate dengan Laravel API backend
2. ✅ Implement token-based authentication
3. ✅ Add push notifications
4. ✅ Implement image upload untuk profile
5. ✅ Add offline mode dengan local storage
6. ✅ Implement real-time tracking
7. ✅ Add analytics & crash reporting

## Resources

- [Flutter Documentation](https://docs.flutter.dev/)
- [Google Fonts](https://pub.dev/packages/google_fonts)
- [HTTP Package](https://pub.dev/packages/http)
- [Provider State Management](https://pub.dev/packages/provider)
