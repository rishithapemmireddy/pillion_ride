# Phillion Ride App - Navigation Flow

## Complete Navigation Structure

The app now follows this flow:

```
RegistrationScreen
    ↓ (Complete registration)
HomeScreen
    ↓ (Click "Offer a Ride")
OfferRideScreen (Active Rides Tab - Default)
    ↓ (Click "View Requests (1)")
BookingRequestsModal (Bottom Sheet)
    ↓ (Click "Confirm" button)
RideMapScreen
    ↓ (Click "I have Arrived")
TripDetailsScreen
```

## Screen Details

### 1. OfferRideScreen
**File**: `lib/screens/offer_ride_screen.dart`
- Shows **Active Rides** tab by default
- Displays active ride card with:
  - Vehicle info (Honda Activa)
  - Ride date/time
  - Active status badge
  - Route details (From/To locations)
  - Rider name and fare (₹100)
- Two tabs: "Active Rides" and "History"
- **"View Requests (1)" button** → Opens BookingRequestsModal

### 2. BookingRequestsModal
**Implemented in**: `lib/screens/offer_ride_screen.dart`
- Bottom sheet modal showing booking requests
- Displays rider details:
  - Avatar with initials (RK)
  - Name and phone number
  - Call and Chat action buttons
  - Route details (From/To)
- **Action buttons**:
  - "Reject" - Decline the request
  - "Confirm" → Navigate to RideMapScreen

### 3. RideMapScreen
**File**: `lib/screens/ride_map_screen.dart`
- Full-screen map view (placeholder, ready for Mapbox integration)
- Bottom card with:
  - Rider info (Avatar, name, phone)
  - Call and Chat buttons
  - Trip Details section:
    - From location
    - To location
    - Distance (6.2 km)
    - Fare (₹100)
- **Action buttons**:
  - "Cancel Ride" - Go back
  - "I have Arrived" → Navigate to TripDetailsScreen

### 4. TripDetailsScreen
**File**: `lib/screens/trip_details_screen.dart`
- AppBar with back button
- Rider information card
- Trip Details section showing:
  - From location with blue marker
  - To location with red marker
- Distance and Fare information
- **Action buttons**:
  - "Cancel Ride" - Go back
  - "Trip Completed" - Shows confirmation dialog

## API Key Information
- **Mapbox API Key**: `pk.eyJ1IjoicmFqZW5kcmE5OTUwIiwiYSI6ImNtajhsajg0MDAxYnYzcHF0c3Z1bjM0OGIifQ.VQCWQADfuUyVO_6Qch8jUQ`
- Ready to integrate into RideMapScreen with mapbox_gl package

## File Structure
```
lib/
├── main.dart
├── screens/
│   ├── registration_screen.dart
│   ├── home_screen.dart
│   ├── offer_ride_screen.dart       # Active Rides + Booking Requests Modal
│   ├── ride_map_screen.dart         # Map view with rider info
│   ├── trip_details_screen.dart     # Trip completion screen
│   └── booking_requests_screen.dart # Standalone (alternative)
```

## Color Scheme
- **Primary Blue**: `#0052CC` - Buttons, active states
- **Green**: `#4CAF50` - Status badges, call button
- **Blue**: Chat button
- **Red**: Destination/cancel actions
- **Amber**: Rider avatar background
- **Grays**: Text and borders

## How to Run
```bash
cd my_app
flutter pub get
flutter run
```

## Dependencies Added
- `mapbox_gl: ^0.16.0` - For map integration

## Next Steps
To complete Mapbox integration:
1. Add Mapbox API key to RideMapScreen
2. Initialize MapboxMap widget with route tracking
3. Display real-time location updates
