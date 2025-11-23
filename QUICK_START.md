# FlexPark Car Rental App - Setup Guide

## Current Status ✅

Your app is now ready to run! The code is clean and all files are properly configured.

## Quick Start

### Option 1: Run with Placeholder API Key (Will show map but with watermark)

The app is currently configured with a dummy API key. You can run it now and it should work, but Google Maps will display a "For development purposes only" watermark.

```bash
flutter clean
flutter pub get
cd ios && pod install && cd ..
flutter run
```

### Option 2: Add Your Own Google Maps API Key (Recommended)

To get a fully functional map without watermarks, you need a Google Maps API key:

#### Step 1: Get Your API Key

1. Go to [Google Cloud Console](https://console.cloud.google.com/)
2. Create a new project or select an existing one
3. Enable these APIs:
   - **Maps SDK for iOS**
   - **Maps SDK for Android**
4. Go to "Credentials" and create an API Key
5. (Optional) Restrict the key to your app's bundle ID for security

#### Step 2: Add API Key to Your App

**For iOS:**
Edit `ios/Runner/AppDelegate.swift` and replace the dummy key:
```swift
GMSServices.provideAPIKey("YOUR_ACTUAL_API_KEY_HERE")
```

**For Android:**
Edit `android/app/src/main/AndroidManifest.xml` and replace:
```xml
<meta-data
    android:name="com.google.android.geo.API_KEY"
    android:value="YOUR_ACTUAL_API_KEY_HERE"/>
```

#### Step 3: Run the App

```bash
flutter clean
flutter pub get
cd ios && pod install && cd ..
flutter run
```

## App Features

### 1. Welcome Screen
- Dark themed landing page
- Car image background
- "Let's Go" button to navigate to map

### 2. Map Screen
- Interactive Google Maps
- 4 car markers in Bucharest area:
  - Fortuner GR - 45 RON/day
  - BMW X5 - 65 RON/day
  - Mercedes GLC - 55 RON/day
  - Audi Q7 - 70 RON/day
- Tap any marker to see details

### 3. Car Detail Modal
- Bottom sheet with car information
- Car photo, name, distance
- Features: Fuel type, Acceleration, Cooling
- Price and "Book Now" button

## Project Structure

```
lib/
├── main.dart                          # App entry point
├── models/
│   └── car.dart                       # Car data model
├── screens/
│   ├── welcome_screen.dart            # Landing page
│   └── car_rental_map_screen.dart     # Map with cars
└── widgets/
    └── car_detail_modal.dart          # Car details bottom sheet
```

## Troubleshooting

### Issue: "For development purposes only" watermark on map
**Solution:** Add your own Google Maps API key (see Option 2 above)

### Issue: Map shows gray screen
**Solution:** Make sure you have a valid API key and the Maps SDK is enabled in Google Cloud Console

### Issue: App crashes on iOS
**Solution:** Make sure iOS deployment target is 14.0+
```bash
cd ios
pod install
cd ..
flutter clean
flutter run
```

### Issue: Simulator issues
**Solution:** Try resetting the simulator:
```bash
xcrun simctl shutdown all
xcrun simctl erase all
```

## Requirements

- Flutter SDK 3.9.2+
- iOS 14.0+
- Android API 21+
- Google Maps API key (optional but recommended)

## Adding More Cars

Edit `lib/screens/car_rental_map_screen.dart` and add entries to the `_availableCars` list:

```dart
Car(
  id: '5',
  name: 'Tesla Model 3',
  imageUrl: 'YOUR_IMAGE_URL',
  pricePerDay: 80.00,
  currency: 'RON',
  position: const LatLng(44.4200, 26.1100),
  distance: 1.5,
  fuelType: 'Electric',
  fuelCapacity: '75kWh',
  acceleration: '0-100km/s: 5.3s',
  coolSystem: 'Cool Climate',
),
```

## Customization

### Change Initial Map Location

Edit `_initialPosition` in `car_rental_map_screen.dart`:
```dart
static const CameraPosition _initialPosition = CameraPosition(
  target: LatLng(YOUR_LATITUDE, YOUR_LONGITUDE),
  zoom: 14.0,
);
```

### Change App Name

Edit `pubspec.yaml`:
```yaml
name: your_app_name
```

### Change Colors

The app uses these main colors:
- Welcome screen background: `Color(0xFF2C3240)`
- Modal background: `Color(0xFF2C3240)`
- Button: `Colors.white`

## Next Steps

1. Get your Google Maps API key
2. Add it to both iOS and Android
3. Run `flutter clean && flutter pub get`
4. Run `cd ios && pod install && cd ..`
5. Run `flutter run`

Enjoy your car rental app! 🚗

