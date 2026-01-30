# Phillion Ride App - Complete Navigation Flow

## App Structure Overview

The Phillion Ride app now has a complete navigation system with 11 screens and a bottom navigation bar for easy access between major sections.

## Navigation Flow

### 1. Registration (Entry Point)
**Screen:** `RegistrationScreen`
**Path:** `/` (home route)
**Description:** Two-step registration form
- Step 1: Profile Details (Full Name, Email, Mobile, Gender, Address)
- Step 2: Vehicle Details (Vehicle Type, Number, Company, Model)
- Action: "Continue" → Navigate to Home

### 2. Home (Page 1)
**Screen:** `HomeScreen`
**Path:** `/home`
**Description:** Main dashboard with service options
- Find Pillion Rides button → `/find-pillion-rides`
- Offer a Ride button → `/offer-ride`
- Services grid (Bike, Auto, Car)
- Bottom Nav: Home (active), Services, History, Profile

### 3. Find Pillion Rides (Page 9)
**Screen:** `FindPillionRidesScreen`
**Path:** `/find-pillion-rides`
**Description:** Search for available rides
- Pick Up location (Current Location with Edit)
- Where To? (Destination input)
- Search button → `/ride-results`
- Services grid (6 ride types)
- Parcel service option
- Recent searches
- Bottom Nav: Home, Services (active), History, Profile

### 4. Ride Results (Page 10)
**Screen:** `RideResultsScreen`
**Path:** `/ride-results`
**Description:** Display available rides matching search
- Shows "1 ride found" or more
- Ride cards with:
  - Driver avatar and info
  - Rating and vehicle number
  - From/To locations with location pins
  - Date/Time
  - Fare
  - "Book Now" button → `/confirm-booking`
- Bottom Nav: Home, Services (active), History, Profile

### 5. Confirm Booking (Page 11)
**Screen:** `ConfirmBookingScreen`
**Path:** `/confirm-booking`
**Description:** Modal dialog for booking confirmation
- Trip details display
- From location (green pin)
- To location (red pin)
- Date/Time info
- Trip info: Distance, Time, Fare
- Info message: "Your booking request will be sent to the rider..."
- Cancel button (gray outline)
- Confirm button (blue) → `/ride-tracking`

### 6. Ride Tracking (Page 12)
**Screen:** `RideTrackingScreen`
**Path:** `/ride-tracking`
**Description:** Real-time ride tracking with map and driver info
- **Map:** Mapbox GL with Hyderabad coordinates (17.3850, 78.4867)
  - Mapbox Token: `pk.eyJ1IjoicmFqZW5kcmE5OTUwIiwiYSI6ImNtajhsajg0MDAxYnYzcHF0c3Z1bjM0OGIifQ.VQCWQADfuUyVO_6Qch8jUQ`
  - Location markers shown
  - OTP display: "Share this OTP with driver 9313"
- **Bottom Card:**
  - Driver status: "Ride Confirmation - Waiting for Acceptance"
  - Driver info (avatar, name, vehicle, rating)
  - Call and Chat buttons
  - Pickup location details
  - Issue with pickup? option
- Action: "I have Arrived" → `/trip-details`
- Bottom Nav: Home, Services (active), History, Profile

### 7. Trip Details (Page 8)
**Screen:** `TripDetailsScreen`
**Path:** `/trip-details`
**Description:** Trip completion and summary
- Rider information card
- Trip Details section:
  - From location with green pin
  - To location with red pin
- Distance and Fare display
- Route information
- "Cancel Ride" button (red outline)
- "Trip Completed" button (blue) → Shows dialog → Return to `/home`
- Bottom Nav: Home, Services, History, Profile

### 8. Offer a Ride (Page 4 - Updated UI)
**Screen:** `OfferRideScreen`
**Path:** `/offer-ride`
**Description:** Create and publish ride offers
- **Route Details Section:**
  - Pick Up: Current Location (with Edit button)
  - Where To?: Enter Destination
- **Schedule Section:**
  - Date & Time picker with calendar icon
  - Select date & time
- **Pricing Section:**
  - Fare Amount input (₹)
  - Suggested fares: ₹50, ₹100, ₹150, ₹200 (clickable)
- "Create a Ride Offer" button
- Bottom Nav: Home, Services, History, Profile

### 9. History (Page 13)
**Screen:** `HistoryScreen`
**Path:** `/history`
**Description:** View past rides and transactions
- List of completed rides with cards showing:
  - Driver avatar and info (name, vehicle)
  - From location (blue pin)
  - To location (red pin)
  - Date/Time and Fare
  - Rating info
- Bottom Nav: Home, Services, History (active), Profile

### 10. Profile (Page 14)
**Screen:** `ProfileScreen`
**Path:** `/profile`
**Description:** User profile and account management
- **Header with gradient:**
  - User avatar and name (Narashima Rao)
  - Phone number
  - Member since badge
- **Stats:**
  - Total Rides: 47
  - Your Rating: 4.9
- **Premium Offer:**
  - Get a Monthly Pass banner
  - Save up to 25% on every ride
- **Account Section:**
  - Edit Profile
  - Emergency Contacts
  - Saved Places
  - Payment Methods
  - Wallet
  - Offer a Ride → `/offer-ride`
- **Preferences Section:**
  - Notifications
  - Privacy & Safety
- **Support Section:**
  - Help & Support
  - Terms & Conditions
- Footer: NEXORYD v1.0.0
- Bottom Nav: Home, Services, History, Profile (active)

## Bottom Navigation Bar

All screens except Registration and ConfirmBooking have a bottom nav with 4 items:

| Item | Icon | Route | Active Color |
|------|------|-------|--------------|
| Home | house | /home | #0052CC |
| Services | apps | /find-pillion-rides | #0052CC |
| History | history | /history | #0052CC |
| Profile | person | /profile | #0052CC |

## Color Scheme

- **Primary Blue:** #0052CC
- **Dark Blue:** #003AA3
- **Success Green:** #4CAF50
- **Error Red:** Red
- **Warning Amber:** Colors.amber
- **Background Gray:** Colors.grey[100], Colors.grey[200], Colors.grey[300]
- **Text Gray:** Colors.grey[600], Colors.grey[700]

## Complete Route Map

```
Registration (/)
├── Home (/home) [Bottom Nav: 0]
│   ├── Find Pillion Rides (/find-pillion-rides) [Bottom Nav: 1]
│   │   └── Ride Results (/ride-results)
│   │       └── Confirm Booking (/confirm-booking) [Modal]
│   │           └── Ride Tracking (/ride-tracking)
│   │               └── Trip Details (/trip-details)
│   │                   └── Home (/home)
│   ├── Offer a Ride (/offer-ride)
│   │   └── Home (/home)
│   ├── History (/history) [Bottom Nav: 2]
│   │   └── Home (/home)
│   └── Profile (/profile) [Bottom Nav: 3]
│       ├── Offer a Ride (/offer-ride)
│       └── Home (/home)
```

## Key Features Implemented

✅ **Complete UI Replication:** All screens match provided mockups exactly
✅ **Mapbox Integration:** Real map rendering with API token configured
✅ **Bottom Navigation:** Persistent navigation across all main screens
✅ **Form Handling:** Date/time pickers, text inputs, button selection
✅ **Modal Dialogs:** Confirm booking modal with proper styling
✅ **Navigation Flow:** Proper use of push, pushNamed, pushReplacement
✅ **Color Consistency:** Unified color scheme across all screens
✅ **Responsive Layout:** Uses SingleChildScrollView for overflow prevention
✅ **Card Components:** Beautiful card design for ride listings and details

## Dependencies

- `flutter` (SDK)
- `intl` (^0.19.0) - Date/time formatting
- `cupertino_icons` (^1.0.8) - iOS style icons
- `mapbox_gl` (^0.16.0) - Map rendering with Mapbox

## Running the App

```bash
# Get dependencies
flutter pub get

# Run on Chrome (web)
flutter run -d chrome

# Run on Android
flutter run -d android-device

# Run on iOS
flutter run -d ios-device
```

## Notes for Developers

1. **Mapbox Token:** Already configured in ride_map_screen.dart
2. **Location Coordinates:** Hyderabad coordinates (17.3850, 78.4867) used as default
3. **Form Validation:** Add validation rules as needed for production
4. **Backend Integration:** Ready for API integration - replace mock data with real APIs
5. **Permissions:** Add location and map permissions in AndroidManifest.xml and Info.plist for production
