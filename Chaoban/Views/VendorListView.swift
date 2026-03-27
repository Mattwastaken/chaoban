//
//  VendorListView.swift
//  Chaoban
//
//  Created by Smith (Matt) Thamakaison on 1/1/26.
//

import SwiftUI
import CoreLocation

struct VendorListView: View {
    @Environment(VendorStore.self) private var vendorStore
    @Environment(LocationManager.self) private var locationManager
    @Environment(UserStore.self) private var userStore
    @State private var searchText = ""
    @State private var selectedCuisine: String? = nil
    
    var filteredVendors: [Vendor] {
        var vendors = vendorStore.vendors.filter { $0.submissionStatus == .approved }
        
        if !searchText.isEmpty {
            vendors = vendors.filter { vendor in
                vendor.name.localizedCaseInsensitiveContains(searchText) ||
                vendor.description.localizedCaseInsensitiveContains(searchText) ||
                vendor.cuisineType.localizedCaseInsensitiveContains(searchText)
            }
        }
        
        if let selectedCuisine = selectedCuisine {
            vendors = vendors.filter { $0.cuisineType == selectedCuisine }
        }
        
        // Sort by distance if location is available
        if let userLocation = locationManager.location {
            vendors = vendors.sorted { vendor1, vendor2 in
                let loc1 = CLLocation(latitude: vendor1.location.latitude, longitude: vendor1.location.longitude)
                let loc2 = CLLocation(latitude: vendor2.location.latitude, longitude: vendor2.location.longitude)
                return userLocation.distance(from: loc1) < userLocation.distance(from: loc2)
            }
        } else {
            vendors = vendors.sorted { $0.rating > $1.rating }
        }
        
        return vendors
    }
    
    var cuisineTypes: [String] {
        Array(Set(vendorStore.vendors.map { $0.cuisineType })).sorted()
    }
    
    var body: some View {
        NavigationStack {
            VStack(spacing: 0) {
                // Search and filter bar - Fixed at top
                VStack(spacing: 12) {
                    SearchBar(text: $searchText)
                    
                    ScrollView(.horizontal, showsIndicators: false) {
                        HStack(spacing: 8) {
                            FilterChip(
                                title: "All",
                                isSelected: selectedCuisine == nil,
                                action: { selectedCuisine = nil }
                            )
                            
                            ForEach(cuisineTypes, id: \.self) { cuisine in
                                FilterChip(
                                    title: cuisine,
                                    isSelected: selectedCuisine == cuisine,
                                    action: { selectedCuisine = cuisine }
                                )
                            }
                        }
                        .padding(.horizontal)
                    }
                }
                .padding(.vertical, 12)
                .background(Color(.systemBackground))
                
                // Scrollable Vendor List
                if filteredVendors.isEmpty {
                    ScrollView {
                        VStack(spacing: 16) {
                            Image(systemName: "fork.knife.circle")
                                .font(.system(size: 60))
                                .foregroundColor(.secondary)
                            Text("No vendors found")
                                .font(.headline)
                                .foregroundColor(.secondary)
                            Text("Try adjusting your search or filters")
                                .font(.subheadline)
                                .foregroundColor(.secondary)
                        }
                        .frame(maxWidth: .infinity)
                        .padding(.top, 100)
                    }
                } else {
                    ScrollView {
                        LazyVStack(spacing: 20) {
                            ForEach(filteredVendors) { vendor in
                                NavigationLink(value: vendor) {
                                    VendorCard(vendor: vendor, userLocation: locationManager.location)
                                }
                                .buttonStyle(.plain)
                            }
                        }
                        .padding()
                    }
                }
            }
            .navigationTitle("Discover")
            .navigationBarTitleDisplayMode(.large)
            .navigationDestination(for: Vendor.self) { vendor in
                VendorDetailView(vendor: vendor)
                    .environment(userStore)
            }
        }
    }
}

struct SearchBar: View {
    @Binding var text: String
    
    var body: some View {
        HStack(spacing: 12) {
            Image(systemName: "magnifyingglass")
                .foregroundColor(.secondary)
            
            TextField("Search vendors...", text: $text)
                .textFieldStyle(.plain)
            
            if !text.isEmpty {
                Button(action: { text = "" }) {
                    Image(systemName: "xmark.circle.fill")
                        .foregroundColor(.secondary)
                }
            }
        }
        .padding(14)
        .background(Color(.systemGray6))
        .cornerRadius(12)
        .padding(.horizontal)
    }
}

struct FilterChip: View {
    let title: String
    let isSelected: Bool
    let action: () -> Void
    
    var body: some View {
        Button(action: action) {
            Text(title)
                .font(.subheadline)
                .fontWeight(isSelected ? .semibold : .regular)
                .foregroundColor(isSelected ? .white : .black)
                .padding(.horizontal, 18)
                .padding(.vertical, 10)
                .background(isSelected ? Color.black : Color(.systemGray5))
                .cornerRadius(20)
        }
    }
}

struct VendorCard: View {
    let vendor: Vendor
    let userLocation: CLLocation?
    
    var distance: String? {
        guard let userLocation = userLocation else { return nil }
        let vendorLocation = CLLocation(latitude: vendor.location.latitude, longitude: vendor.location.longitude)
        let distanceInMeters = userLocation.distance(from: vendorLocation)
        
        if distanceInMeters < 1000 {
            return String(format: "%.0f m away", distanceInMeters)
        } else {
            return String(format: "%.1f km away", distanceInMeters / 1000)
        }
    }
    
    var body: some View {
        VStack(alignment: .leading, spacing: 0) {
            // Image
            ZStack(alignment: .topTrailing) {
                Rectangle()
                    .fill(
                        LinearGradient(
                            colors: [Color.black.opacity(0.3), Color.black.opacity(0.1)],
                            startPoint: .topLeading,
                            endPoint: .bottomTrailing
                        )
                    )
                    .frame(height: 220)
                    .cornerRadius(16, corners: [.topLeft, .topRight])
                    .overlay(
                        Image(systemName: "photo")
                            .font(.system(size: 50))
                            .foregroundColor(.white.opacity(0.6))
                    )
                
                if vendor.isVerified {
                    Image(systemName: "checkmark.seal.fill")
                        .foregroundColor(.blue)
                        .font(.title3)
                        .padding(8)
                        .background(Color.white.opacity(0.9))
                        .clipShape(Circle())
                        .padding()
                }
            }
            
            // Content
            VStack(alignment: .leading, spacing: 12) {
                Text(vendor.name)
                    .font(.title2)
                    .fontWeight(.bold)
                
                Text(vendor.cuisineType)
                    .font(.subheadline)
                    .foregroundColor(.secondary)
                
                HStack(spacing: 12) {
                    HStack(spacing: 4) {
                        Image(systemName: "star.fill")
                            .foregroundColor(.yellow)
                            .font(.subheadline)
                        Text(String(format: "%.1f", vendor.rating))
                            .font(.subheadline)
                            .fontWeight(.semibold)
                        Text("(\(vendor.reviewCount))")
                            .font(.caption)
                            .foregroundColor(.secondary)
                    }
                    
                    if let distance = distance {
                        HStack(spacing: 4) {
                            Image(systemName: "location.fill")
                                .foregroundColor(.secondary)
                                .font(.caption)
                            Text(distance)
                                .font(.caption)
                                .foregroundColor(.secondary)
                        }
                    }
                }
                
                Text(vendor.description)
                    .font(.body)
                    .foregroundColor(.secondary)
                    .lineLimit(3)
                    .fixedSize(horizontal: false, vertical: true)
            }
            .padding()
        }
        .background(Color(.systemBackground))
        .cornerRadius(16)
        .shadow(color: Color.black.opacity(0.1), radius: 10, x: 0, y: 4)
    }
}

#Preview {
    VendorListView()
        .environment(VendorStore())
        .environment(LocationManager())
}
