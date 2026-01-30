# Phillion Ride App - Refactored Structure

## File Organization

The Flutter app has been restructured into separate, organized files for better maintainability:

```
lib/
├── main.dart                      # App entry point and routing
├── screens/
│   ├── registration_screen.dart   # Multi-step registration form
│   ├── home_screen.dart           # Main dashboard
│   └── offer_ride_screen.dart     # Ride offering interface
```

## File Descriptions

### 1. **lib/main.dart**
- **Purpose**: App entry point and route configuration
- **Contents**:
  - `MyApp` class: Root widget with theme and routing setup
  - Named routes: `/home` and `/offer-ride`
  - Primary color: `#0052CC` (Blue)
- **Imports**: All three screens

### 2. **lib/screens/registration_screen.dart**
- **Purpose**: Multi-step user registration form
- **Features**:
  - Step 1: Profile Details (Full Name, Email, Mobile, Gender, Address)
  - Step 2: Vehicle Details (Type, Number, Company, Model)
  - Smooth PageView navigation between steps
  - Progress indicators showing completion
  - Navigation to HomeScreen on completion
- **State Management**: StatefulWidget with TextEditingController
- **Methods**:
  - `nextStep()`: Navigates between steps and to home
  - `buildProfileDetailsStep()`: Renders profile form
  - `buildVehicleDetailsStep()`: Renders vehicle form
  - `buildGenderButton()`: Gender selection buttons
  - `buildProgressIndicator()`: Visual progress bars

### 3. **lib/screens/home_screen.dart**
- **Purpose**: Main dashboard after registration
- **Features**:
  - AppBar with menu and notifications icon
  - "Offer a Ride" button for navigation
  - Simple, clean interface
- **Navigation**: Routes to OfferRideScreen
- **State Management**: StatefulWidget

### 4. **lib/screens/offer_ride_screen.dart**
- **Purpose**: Ride offering interface with two tabs
- **Features**:
  - **Route Details Section**:
    - Pickup location with edit button
    - Destination input with location indicator
  - **Schedule Section**:
    - Date and time picker
    - Formatted output (dd MMM yyyy, hh:mm a)
  - **Pricing Section**:
    - Fare amount input with ₹ currency
    - Suggested fare buttons (₹50, ₹100, ₹150, ₹200)
  - **Active Rides Tab**: Shows active ride cards with:
    - Vehicle info and status
    - Route details (From/To locations)
    - Rider name and fare
    - "View Requests" button
  - **History Tab**: Placeholder for historical rides
- **State Management**: StatefulWidget
- **Methods**:
  - `buildActiveRidesTab()`: Renders active rides list
  - `_selectDateTime()`: Date/time picker logic
- **Dependencies**: `intl` package for date formatting

## Routing Structure

```
RegistrationScreen (Home)
    ↓ (Next button on Step 2)
HomeScreen
    ↓ (Offer a Ride button)
OfferRideScreen
```

## Dependencies

- **flutter**: Core framework
- **intl: ^0.19.0**: Date and time formatting
- **cupertino_icons**: iOS-style icons

## Color Scheme

- **Primary Blue**: `#0052CC` - Buttons, active states
- **Success Green**: `#4CAF50` - Status badges
- **Red**: `#FF0000` - Destination indicators
- **Grays**: `Colors.grey[300]`, `Colors.grey[600]`, etc.

## How to Run

```bash
cd lib
flutter pub get
flutter run
```

## Benefits of This Structure

✅ **Separation of Concerns**: Each screen in its own file
✅ **Maintainability**: Easy to find and modify specific screens
✅ **Scalability**: Simple to add new screens
✅ **Reusability**: Screens can be imported and used in other projects
✅ **Testing**: Individual screens can be tested independently
✅ **Code Organization**: Clean folder structure with dedicated `screens/` directory
