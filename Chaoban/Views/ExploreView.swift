//
//  ExploreView.swift
//  Chaoban
//
//  Created by Smith (Matt) Thamakaison on 1/1/26.
//

import SwiftUI
import CoreLocation

struct ExploreView: View {
    @Environment(VendorStore.self) private var vendorStore
    @Environment(LocationManager.self) private var locationManager
    @Environment(UserStore.self) private var userStore
    @State private var searchText = ""
    
    var body: some View {
        NavigationStack {
            VStack(spacing: 0) {
                // Search and Filter Bar
                VStack(spacing: 12) {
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
                    
                    // Filter and Sort Buttons
                    HStack(spacing: 12) {
                        Button(action: {}) {
                            HStack {
                                Image(systemName: "slider.horizontal.3")
                                Text("Filter")
                            }
                            .font(.subheadline)
                            .foregroundColor(.black)
                            .padding(.horizontal, 16)
                            .padding(.vertical, 10)
                            .background(Color(.systemGray6))
                            .cornerRadius(8)
                        }
                        
                        Button(action: {}) {
                            HStack {
                                Image(systemName: "arrow.up.arrow.down")
                                Text("Sort")
                            }
                            .font(.subheadline)
                            .foregroundColor(.black)
                            .padding(.horizontal, 16)
                            .padding(.vertical, 10)
                            .background(Color(.systemGray6))
                            .cornerRadius(8)
                        }
                        
                        Spacer()
                        
                        Text("\(filteredVendors.count) results")
                            .font(.subheadline)
                            .foregroundColor(.secondary)
                    }
                }
                .padding()
                .background(Color(.systemBackground))
                
                Divider()
                
                // Vendor List
                ScrollView {
                    if filteredVendors.isEmpty {
                        VStack(spacing: 16) {
                            Image(systemName: "magnifyingglass")
                                .font(.system(size: 60))
                                .foregroundColor(.secondary.opacity(0.5))
                            Text("No vendors found")
                                .font(.title2)
                                .fontWeight(.semibold)
                            Text("Try adjusting your search")
                                .font(.subheadline)
                                .foregroundColor(.secondary)
                        }
                        .padding(.top, 100)
                    } else {
                        LazyVStack(spacing: 16) {
                            ForEach(filteredVendors) { vendor in
                                NavigationLink(value: vendor) {
                                    LargeVendorCard(vendor: vendor, userLocation: locationManager.location)
                                }
                                .buttonStyle(.plain)
                            }
                        }
                        .padding()
                    }
                }
            }
            .navigationTitle("Explore")
            .navigationBarTitleDisplayMode(.large)
            .navigationDestination(for: Vendor.self) { vendor in
                VendorDetailView(vendor: vendor)
                    .environment(vendorStore)
                    .environment(userStore)
            }
        }
    }
    
    var filteredVendors: [Vendor] {
        var vendors = vendorStore.vendors.filter { $0.submissionStatus == .approved }
        
        if !searchText.isEmpty {
            vendors = vendors.filter { vendor in
                vendor.name.localizedCaseInsensitiveContains(searchText) ||
                vendor.description.localizedCaseInsensitiveContains(searchText) ||
                vendor.cuisineType.localizedCaseInsensitiveContains(searchText)
            }
        }
        
        return vendors.sorted { $0.rating > $1.rating }
    }
}

#Preview {
    ExploreView()
        .environment(VendorStore())
        .environment(LocationManager())
        .environment(UserStore())
}
