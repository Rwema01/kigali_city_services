# Kigali City Services & Places Directory

A Flutter mobile application that helps Kigali residents and visitors locate essential services including hospitals, police stations, libraries, cafés, restaurants, parks, and tourist attractions.

## Features
- **Authentication**: Email/password signup/login with Firebase
- **Directory**: Browse all listings with search and category filters
- **My Listings**: Create, edit, and delete your own listings
- **Map Integration**: View locations on Google Maps with directions
- **Real-time Updates**: Changes appear instantly using Firestore
- **State Management**: Provider for UI updates and business logic

## Screens
| Screen | Description |
|--------|-------------|
| Login | Email/password authentication |
| Directory | Browse and search all listings |
| My Listings | Manage user-created listings |
| Map View | View all locations on map |
| Details | Full info with embedded map |
| Settings | Profile and notification toggle |

## Firestore Structure
**Collection:** `listings`

| Field | Type | Description |
|-------|------|-------------|
| name | String | Place name |
| category | String | Hospital, Café, etc. |
| address | String | Physical address |
| contact | String | Phone number |
| description | String | Details about place |
| latitude | Double | Map coordinate |
| longitude | Double | Map coordinate |
| createdBy | String | User UID of creator |
| timestamp | Timestamp | Creation time |

## Tech Stack
- Flutter / Dart
- Firebase Authentication
- Cloud Firestore
- Google Maps SDK
- Provider (state management)

## Setup
```bash
# Clone repository
git clone https://github.com/Rwema01/kigali_city_services.git

# Install dependencies
flutter pub get

# Configure Firebase
flutterfire configure

# Run app
flutter run
Demo Video

The demo shows authentication, CRUD operations, search/filter, map integration, and Firebase Console updates.

Author

Gisa Rwema
Mobile Application Development
Individual Assignment 2
