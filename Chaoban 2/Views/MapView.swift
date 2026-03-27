//
//  MapView.swift
//  Chaoban
//
//  Created by Smith (Matt) Thamakaison on 1/1/26.
//

import SwiftUI
import MapKit
import CoreLocation

struct MapView: View {
    @Environment(VendorStore.self) private var vendorStore
    @Environment(LocationManager.self) private var locationManager
    @Environment(UserStore.self) private var userStore
    @State private var region = MKCoordinateRegion(
        center: CLLocationCoordinate2D(latitude: 13.7563, longitude: 100.5018), // Bangkok
        span: MKCoordinateSpan(latitudeDelta: 0.1, longitudeDelta: 0.1)
    )
    @State private var selectedVendor: Vendor? = nil
    @State private var searchText = ""
    @State private var showMap = true
    
    var filteredVendors: [Vendor] {
        var vendors = approvedVendors
        
        if !searchText.isEmpty {
            vendors = vendors.filter { vendor in
                vendor.name.localizedCaseInsensitiveContains(searchText) ||
                vendor.description.localizedCaseInsensitiveContains(searchText) ||
                vendor.cuisineType.localizedCaseInsensitiveContains(searchText)
            }
        }
        
        // Sort by distance if location is available
        if let userLocation = locationManager.location {
            vendors = vendors.sorted { vendor1, vendor2 in
                let loc1 = CLLocation(latitude: vendor1.location.latitude, longitude: vendor1.location.longitude)
                let loc2 = CLLocation(latitude: vendor2.location.latitude, longitude: vendor2.location.longitude)
                return userLocation.distance(from: loc1) < userLocation.distance(from: loc2)
            }
        }
        
        return vendors
    }
    
    var body: some View {
        NavigationStack {
            ZStack(alignment: .top) {
                // Full Screen Map
                if showMap {
                    let mapPosition = MapCameraPosition.region(region)
                    Map(initialPosition: mapPosition) {
                        ForEach(approvedVendors) { vendor in
                            let isSelected = selectedVendor?.id == vendor.id
                            Annotation(vendor.name, coordinate: vendor.location.coordinate) {
                                MapPinView(
                                    vendor: vendor,
                                    isSelected: isSelected,
                                    onTap: {
                                        withAnimation {
                                            selectedVendor = vendor
                                            region = MKCoordinateRegion(
                                                center: vendor.location.coordinate,
                                                span: MKCoordinateSpan(latitudeDelta: 0.01, longitudeDelta: 0.01)
                                            )
                                        }
                                    }
                                )
                            }
                        }
                    }
                    .onMapCameraChange(frequency: .continuous) { context in
                        region = context.region
                    }
                    .ignoresSafeArea(edges: .all)
                } else {
                    // List View
                    ScrollView {
                        LazyVStack(spacing: 12) {
                            ForEach(filteredVendors.prefix(20)) { vendor in
                                Button(action: {
                                    withAnimation {
                                        selectedVendor = vendor
                                        showMap = true
                                        region = MKCoordinateRegion(
                                            center: vendor.location.coordinate,
                                            span: MKCoordinateSpan(latitudeDelta: 0.01, longitudeDelta: 0.01)
                                        )
                                    }
                                }) {
                                    VendorSearchCard(vendor: vendor, userLocation: locationManager.location)
                                }
                                .buttonStyle(.plain)
                            }
                        }
                        .padding()
                    }
                    .background(Color(.systemBackground))
                }
                
                // Search Bar Overlay (only when map is shown)
                if showMap {
                    VStack {
                        // Search Bar
                        HStack(spacing: 12) {
                            HStack {
                                Image(systemName: "magnifyingglass")
                                    .foregroundColor(.secondary)
                                
                                TextField("Search vendors...", text: $searchText)
                                    .textFieldStyle(.plain)
                                
                                if !searchText.isEmpty {
                                    Button(action: { searchText = "" }) {
                                        Image(systemName: "xmark.circle.fill")
                                            .foregroundColor(.secondary)
                                    }
                                }
                            }
                            .padding(12)
                            .background(Color(.systemBackground))
                            .cornerRadius(12)
                            .shadow(radius: 4)
                            
                            // Toggle Map/List View
                            Button(action: {
                                withAnimation {
                                    showMap.toggle()
                                    if !showMap {
                                        selectedVendor = nil
                                    }
                                }
                            }) {
                                Image(systemName: "list.bullet")
                                    .font(.title3)
                                    .foregroundColor(.primary)
                                    .frame(width: 44, height: 44)
                                    .background(Color(.systemBackground))
                                    .cornerRadius(12)
                                    .shadow(radius: 4)
                            }
                        }
                        .padding()
                        
                        Spacer()
                    }
                } else {
                    // Search Bar for List View
                    VStack {
                        HStack(spacing: 12) {
                            HStack {
                                Image(systemName: "magnifyingglass")
                                    .foregroundColor(.secondary)
                                
                                TextField("Search vendors...", text: $searchText)
                                    .textFieldStyle(.plain)
                                
                                if !searchText.isEmpty {
                                    Button(action: { searchText = "" }) {
                                        Image(systemName: "xmark.circle.fill")
                                            .foregroundColor(.secondary)
                                    }
                                }
                            }
                            .padding(12)
                            .background(Color(.systemGray6))
                            .cornerRadius(12)
                            
                            // Toggle Map/List View
                            Button(action: {
                                withAnimation {
                                    showMap.toggle()
                                }
                            }) {
                                Image(systemName: "map")
                                    .font(.title3)
                                    .foregroundColor(.primary)
                                    .frame(width: 44, height: 44)
                                    .background(Color(.systemGray6))
                                    .cornerRadius(12)
                            }
                        }
                        .padding()
                        .background(Color(.systemBackground))
                    }
                }
                
                // Selected Vendor Card at Bottom (when vendor is selected on map)
                if let selectedVendor = selectedVendor, showMap {
                    VStack {
                        Spacer()
                        
                        NavigationLink(value: selectedVendor) {
                            VendorMapCard(vendor: selectedVendor)
                        }
                        .buttonStyle(.plain)
                        .padding()
                        .transition(.move(edge: .bottom).combined(with: .opacity))
                    }
                }
            }
            .navigationTitle("Find Vendors")
            .navigationBarTitleDisplayMode(.inline)
            .navigationDestination(for: Vendor.self) { vendor in
                VendorDetailView(vendor: vendor)
                    .environment(userStore)
            }
            .onAppear {
                updateRegion()
                locationManager.requestLocationPermission()
                locationManager.startLocationUpdates()
            }
            .onChange(of: locationManager.location) { _, _ in
                updateRegion()
            }
        }
    }
    
    private var approvedVendors: [Vendor] {
        vendorStore.vendors.filter { $0.submissionStatus == .approved }
    }
    
    private func updateRegion() {
        if let userLocation = locationManager.location {
            region = MKCoordinateRegion(
                center: userLocation.coordinate,
                span: MKCoordinateSpan(latitudeDelta: 0.05, longitudeDelta: 0.05)
            )
        } else if let firstVendor = approvedVendors.first {
            region = MKCoordinateRegion(
                center: firstVendor.location.coordinate,
                span: MKCoordinateSpan(latitudeDelta: 0.1, longitudeDelta: 0.1)
            )
        }
    }
}

struct VendorSearchCard: View {
    let vendor: Vendor
    let userLocation: CLLocation?
    
    var distance: String? {
        guard let userLocation = userLocation else { return nil }
        let vendorLocation = CLLocation(latitude: vendor.location.latitude, longitude: vendor.location.longitude)
        let distanceInMeters = userLocation.distance(from: vendorLocation)
        
        if distanceInMeters < 1000 {
            return String(format: "%.0fm", distanceInMeters)
        } else {
            return String(format: "%.1fkm", distanceInMeters / 1000)
        }
    }
    
    var body: some View {
        HStack(spacing: 12) {
            // Image
            RoundedRectangle(cornerRadius: 12)
                .fill(Color(.systemGray5))
                .frame(width: 100, height: 100)
                .overlay(
                    Image(systemName: "fork.knife")
                        .font(.title)
                        .foregroundColor(.secondary)
                )
            
            VStack(alignment: .leading, spacing: 8) {
                HStack {
                    Text(vendor.name)
                        .font(.headline)
                        .lineLimit(1)
                    
                    Spacer()
                    
                    if vendor.isVerified {
                        Image(systemName: "checkmark.seal.fill")
                            .foregroundColor(.blue)
                            .font(.caption)
                    }
                }
                
                Text(vendor.cuisineType)
                    .font(.subheadline)
                    .foregroundColor(.secondary)
                
                HStack(spacing: 8) {
                    HStack(spacing: 4) {
                        Image(systemName: "star.fill")
                            .foregroundColor(.yellow)
                            .font(.caption)
                        Text(String(format: "%.1f", vendor.rating))
                            .font(.subheadline)
                            .fontWeight(.medium)
                        Text("(\(vendor.reviewCount))")
                            .font(.caption)
                            .foregroundColor(.secondary)
                    }
                    
                    if let distance = distance {
                        Text("•")
                            .foregroundColor(.secondary)
                        Text(distance)
                            .font(.caption)
                            .foregroundColor(.secondary)
                    }
                }
            }
            
            Spacer()
            
            Image(systemName: "chevron.right")
                .foregroundColor(.secondary)
                .font(.caption)
        }
        .padding()
        .background(Color(.systemBackground))
        .cornerRadius(16)
        .shadow(color: Color.black.opacity(0.1), radius: 4, x: 0, y: 2)
    }
}

struct VendorMapCard: View {
    let vendor: Vendor
    
    var body: some View {
        HStack(spacing: 12) {
            RoundedRectangle(cornerRadius: 12)
                .fill(Color(.systemGray5))
                .frame(width: 80, height: 80)
                .overlay(
                    Image(systemName: "fork.knife")
                        .font(.title2)
                        .foregroundColor(.secondary)
                )
            
            VStack(alignment: .leading, spacing: 4) {
                Text(vendor.name)
                    .font(.headline)
                    .lineLimit(1)
                
                Text(vendor.cuisineType)
                    .font(.subheadline)
                    .foregroundColor(.secondary)
                
                HStack(spacing: 4) {
                    Image(systemName: "star.fill")
                        .foregroundColor(.yellow)
                        .font(.caption)
                    Text(String(format: "%.1f", vendor.rating))
                        .font(.subheadline)
                }
            }
            
            Spacer()
            
            Image(systemName: "chevron.right")
                .foregroundColor(.secondary)
        }
        .padding()
        .background(Color(.systemBackground))
        .cornerRadius(16)
        .shadow(radius: 8)
    }
}

struct MapPinView: View {
    let vendor: Vendor
    let isSelected: Bool
    let onTap: () -> Void
    
    var body: some View {
        Button(action: onTap) {
            VStack(spacing: 4) {
                Image(systemName: "mappin.circle.fill")
                    .font(.system(size: isSelected ? 35 : 30))
                    .foregroundColor(isSelected ? .red : .black)
                    .background(
                        Circle()
                            .fill(.white)
                            .frame(width: 24, height: 24)
                    )
                
                if isSelected {
                    Text(vendor.name)
                        .font(.caption2)
                        .fontWeight(.semibold)
                        .padding(.horizontal, 8)
                        .padding(.vertical, 4)
                        .background(Color.white)
                        .cornerRadius(8)
                        .shadow(radius: 4)
                        .fixedSize()
                }
            }
        }
    }
}

#Preview {
    MapView()
        .environment(VendorStore())
        .environment(LocationManager())
        .environment(UserStore())
}
