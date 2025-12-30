# Rentify - Peer-to-Peer Vehicle Sharing Platform

A premium, modern Flutter mobile app for peer-to-peer vehicle sharing where individuals can rent out their personal cars and bikes.

## Features

### 🏠 Home Screen
- **Search Bar** with location icon for finding vehicles
- **Filter Chips** (Car, Bike, Price, Distance) for easy filtering
- **Vehicle Cards** with:
  - Large vehicle images
  - Vehicle name & type
  - Price per day
  - Star ratings ⭐
  - Distance indicator
  - Key specifications

### 🚗 Vehicle Detail Screen
- **Full-width image carousel** with multiple photos
- **Vehicle specifications** (type, fuel, mileage, seats, transmission)
- **Owner profile card** with avatar and verification badge
- **Availability calendar** (ready for integration)
- **Prominent "Book Now" button**

### 📅 Booking Flow
- **Interactive calendar** with date range selection
- **Price breakdown** showing:
  - Price per day
  - Number of days
  - Subtotal and total
- **Date summary** with start and end dates
- **Booking confirmation screen** with:
  - Success animation
  - Booking details
  - Next steps guide

### 📊 Owner Dashboard
- **Stats cards** showing:
  - Total bookings
  - Earnings
  - Active listings
  - Rating
- **Pending bookings management** with approve/reject buttons
- **Vehicle management** list
- **Quick actions** for owners

### 💬 Chat Interface
- **WhatsApp-style message bubbles**
- **Real-time messaging UI**
- **Chat list** with unread indicators
- **Owner-renter communication**

### 👤 Profile & Settings
- **User profile** with avatar and ratings
- **Booking history** view
- **Settings and preferences**
- **Owner dashboard access**

## Design Features

### Premium UI/UX
- **Minimalist and elegant design**
- **Soft shadows and rounded cards**
- **Smooth gradients** for premium feel
- **Consistent spacing** and clean typography
- **Inter font family** (via Google Fonts) for modern look

### Color Palette
- **Primary Blue**: #1E3A8A (Deep, trustworthy)
- **Accent Teal**: #14B8A6 (Modern, fresh)
- **Accent Emerald**: #10B981 (Success, premium)
- **Neutral backgrounds** with light gray base

### Navigation
- **Bottom navigation bar** with icons:
  - Home
  - Bookings
  - Chat
  - Profile

## Technical Stack

- **Flutter** 3.0+
- **Provider** for state management
- **Google Fonts** for premium typography
- **Carousel Slider** for image galleries
- **Table Calendar** for date selection
- **Cached Network Image** for optimized image loading

## Getting Started

### Prerequisites
- Flutter SDK (3.0.0 or higher)
- Dart SDK
- Android Studio / Xcode (for mobile development)

### Installation

1. Navigate to the project directory:
   ```bash
   cd vehicle_sharing_app
   ```

2. Install dependencies:
   ```bash
   flutter pub get
   ```

3. Run the app:
   ```bash
   flutter run
   ```

## Project Structure

```
lib/
├── main.dart                    # App entry point
├── models/                      # Data models
│   ├── vehicle.dart
│   └── booking.dart
├── providers/                   # State management
│   └── app_provider.dart
├── screens/                     # App screens
│   ├── main_navigation.dart
│   ├── home_screen.dart
│   ├── vehicle_detail_screen.dart
│   ├── booking_screen.dart
│   ├── booking_confirmation_screen.dart
│   ├── bookings_screen.dart
│   ├── chat_screen.dart
│   ├── profile_screen.dart
│   └── owner_dashboard_screen.dart
├── widgets/                     # Reusable widgets
│   ├── search_bar_widget.dart
│   ├── filter_chips.dart
│   └── vehicle_card.dart
└── theme/                       # App theming
    └── app_theme.dart
```

## Key Features Implementation

### State Management
- Provider pattern for global state
- Sample data initialization
- Booking status management
- Filter and search functionality

### UI Components
- Premium card designs with shadows
- Custom buttons and inputs
- Status badges with color coding
- Image carousels and galleries
- Calendar date pickers

### User Flows
1. **Browse** → Search and filter vehicles
2. **View Details** → See full vehicle information
3. **Book** → Select dates and confirm booking
4. **Chat** → Communicate with owner
5. **Manage** → View bookings and profile

## Future Enhancements

- [ ] Real-time chat with Firebase
- [ ] Payment integration
- [ ] Push notifications
- [ ] Damage photo upload (before/after)
- [ ] Map integration for location
- [ ] User authentication
- [ ] Backend API integration
- [ ] Dark mode support
- [ ] Advanced filtering options
- [ ] Vehicle reviews and ratings

## Design Philosophy

This app is designed to feel:
- **Premium**: High-quality visuals and smooth interactions
- **Trustworthy**: Clear information and verification badges
- **Modern**: Contemporary design patterns and typography
- **User-friendly**: Intuitive navigation and clear CTAs

## License

This project is open source and available for personal use.

---

Built with ❤️ using Flutter
