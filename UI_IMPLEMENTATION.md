# Phillion Ride App - UI Implementation

## Overview
A complete Flutter implementation of the Phillion Ride ride-sharing application with multi-step registration and ride offering features.

## Color Scheme
- **Primary Blue**: `#0052CC` - Used for buttons, active states, and interactive elements
- **Success Green**: `#4CAF50` - Used for "Active" status badge
- **Red**: Used for destination pin/location indicator
- **Neutral Grays**: Used for text and backgrounds

## Screens Implemented

### 1. **Registration Screen** (Multi-Step Form)
   
#### Step 1: Profile Details
- **Full Name** input field
- **Email Address** input field
- **Mobile Number** input field with `+91` prefix format
- **Gender Selection** buttons (Male, Female, Others)
- **Address** text area
- **Progress indicators** showing step 1 of 2
- **Next button** for navigation

#### Step 2: Vehicle Details
- **Vehicle Type** dropdown selector
- **Vehicle Number** input field
- **Vehicle Company** input field
- **Vehicle Model** input field
- **Progress indicators** showing step 2 of 2
- **Next button** navigates to Home Screen

### 2. **Home Screen**
- Simple dashboard with "Offer a Ride" button
- AppBar with menu icon and notification icon
- Navigation to Offer a Ride screen

### 3. **Offer a Ride Screen**
Two main sections accessible via bottom tabs:

#### Route Details Section
- **Pickup Location**
  - Current Location (editable)
  - Blue pin indicator
  - Edit button for changes

- **Destination**
  - Search field with red pin indicator
  - "WHERE TO?" placeholder text

#### Schedule Section
- **Date & Time Picker**
  - Click to open date and time selection
  - Format: "DD MMM YYYY, HH:MM AM/PM"

#### Pricing Section
- **Fare Amount** input with ₹ currency symbol
- **Suggested Fares** quick buttons:
  - ₹50, ₹100, ₹150, ₹200
  - Tap to auto-fill fare amount

#### Create a Ride Offer Button
- Full-width blue button
- Navigates to Active Rides view

### 4. **Active Rides Tab**
- Displays active ride offers
- Shows ride details:
  - **Vehicle Info**: Model name and ride date/time
  - **Status Badge**: Green "Active" indicator
  - **Route Details**: 
    - Pickup location (5th Block, Road No-14, Indranagar, Hyderabad)
    - Destination (Block 7, Kukatpally, Hyderabad)
  - **Rider Name**: Rajesh Kumar
  - **Fare Amount**: ₹100 displayed prominently
  - **Action Buttons**:
    - "View Requests (1)" - Primary button
    - Menu button (three dots) for more options

### 5. **History Tab**
- Currently shows placeholder
- Ready for historical ride data

## Design Details

### Typography
- **Headers**: FontWeight.w600, size 16-18
- **Subheaders**: FontWeight.w500, size 13-14
- **Labels**: FontWeight.w500, size 12-13
- **Body Text**: Regular weight, size 12-14
- **Input Hints**: Color grey[400], size 14

### Spacing & Layout
- **Standard Padding**: 16px horizontal
- **Section Gaps**: 24px between major sections
- **Field Gaps**: 8-12px within form groups
- **Border Radius**: 8px for containers, 6px for buttons
- **Elevation**: Subtle borders with grey[300] color

### Components
- **Progress Indicators**: 4px height, rounded ends
- **Gender Buttons**: Outlined with conditional blue background
- **Input Fields**: Text and dropdown with border outlines
- **Buttons**: Full-width primary action buttons
- **Location Cards**: Bordered containers with icon indicators
- **Status Badges**: Rounded with background color

## Navigation Flow
1. **RegistrationScreen** → Step 1 (Profile Details)
2. Step 1 → Step 2 (Vehicle Details)
3. Step 2 → **HomeScreen**
4. HomeScreen → **OfferRideScreen**
5. OfferRideScreen → Tabs (Active Rides / History)

## State Management
- Uses **StatefulWidget** for form management
- **TextEditingController** for input fields
- **PageController** for smooth multi-step navigation
- **TabController** for bottom navigation tabs

## Dependencies
- `flutter`: Core Flutter framework
- `intl: ^0.19.0`: Date/time formatting

## How to Run
```bash
cd my_app
flutter pub get
flutter run
```

## Responsive Design
- Scrollable content with SingleChildScrollView
- Flexible layouts for different screen sizes
- Touch-friendly button sizes (minimum 44x44 logical pixels)
- Readable text sizes across all screens
