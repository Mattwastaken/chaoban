# Chaoban - Thailand Local Food Vendor Discovery App

A beautiful iOS app designed to highlight Thailand's local food stalls and small vendors often overlooked by mainstream platforms.

## Features

### 🗺️ Geolocation & Discovery
- **Map View**: Interactive map showing all verified vendors with their locations
- **Nearby Search**: Find vendors sorted by distance from your current location
- **Location Services**: Automatic location detection with user permission

### 📱 Core Functionality
- **Vendor Profiles**: Comprehensive vendor information including:
  - Name, description, and cuisine type
  - Location with address and map integration
  - Menu items with prices and descriptions
  - Opening hours and schedule
  - Cook stories and recipes
  - Ratings and reviews

### ⭐ Reviews & Stories
- **User Reviews**: Rate and review vendors with star ratings
- **Cook Stories**: Learn about the people behind the food and their recipes
- **Community Engagement**: Helpful reviews and personal connections

### ➕ Vendor Submission
- **Easy Submission**: Users can submit new vendors with:
  - Basic information (name, description, cuisine type)
  - Location (address or GPS coordinates)
  - Photos (up to 5 images)
  - Contact information
- **Staff Review**: All submissions are reviewed before publication

### 🎨 Design
- **Apple Design Guidelines**: Follows Human Interface Guidelines
- **Universal Design**: Works beautifully on iPhone and iPad
- **Modern SwiftUI**: Built with SwiftUI for a native iOS experience
- **Accessible**: User-friendly interface with clear navigation

## App Structure

### Models
- `Vendor.swift`: Vendor data model with location, menu, schedule
- `Review.swift`: Review model with ratings and comments
- `Story.swift`: Cook stories and recipes
- `VendorSubmission.swift`: Submission model for new vendors

### Views
- `MainTabView.swift`: Main tab-based navigation
- `VendorListView.swift`: Discover vendors with search and filters
- `MapView.swift`: Interactive map with vendor locations
- `VendorDetailView.swift`: Comprehensive vendor profile
- `AddReviewView.swift`: Review submission form
- `SubmitVendorView.swift`: Vendor submission form
- `ProfileView.swift`: User profile and app information

### Services
- `LocationManager.swift`: Location services and permissions
- `VendorStore.swift`: Data management and business logic

## Requirements

- iOS 18.0+
- Xcode 16.0+
- Swift 5.0+

## Permissions

The app requires the following permissions:
- **Location (When In Use)**: To find nearby vendors
- **Photo Library**: To upload vendor photos when submitting

## Getting Started

1. Open `Chaoban.xcodeproj` in Xcode
2. Select your development team in project settings
3. Build and run on a simulator or device
4. Grant location permissions when prompted

## Sample Data

The app includes sample vendors to demonstrate functionality:
- Auntie Nok's Pad Thai (Bangkok)
- Uncle Somchai's Mango Sticky Rice (Chatuchak Market)

## Future Enhancements

Potential features for future versions:
- Backend integration for real data
- User authentication
- Favorites and saved vendors
- Push notifications for new vendors
- Social sharing
- Advanced filtering and search
- Recipe collections
- Vendor owner dashboard

## Design Philosophy

Chaoban is designed to celebrate the authentic, local food culture of Thailand. The app focuses on:
- **Accessibility**: Easy to use for all users
- **Community**: Building connections between food lovers and vendors
- **Discovery**: Helping users find hidden gems
- **Stories**: Preserving the personal stories behind the food

---

Built with ❤️ for Thailand's local food community

