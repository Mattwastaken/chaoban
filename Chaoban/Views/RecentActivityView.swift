//
//  RecentActivityView.swift
//  Chaoban
//
//  Created by Smith (Matt) Thamakaison on 1/1/26.
//

import SwiftUI

struct RecentActivityView: View {
    @Environment(VendorStore.self) private var vendorStore
    @Environment(UserStore.self) private var userStore
    
    var recentVendors: [Vendor] {
        guard let user = userStore.currentUser else { return [] }
        return user.recentActivity.compactMap { id in
            vendorStore.vendors.first { $0.id == id && $0.submissionStatus == .approved }
        }
    }
    
    var body: some View {
        ScrollView {
            if recentVendors.isEmpty {
                VStack(spacing: 16) {
                    Image(systemName: "clock")
                        .font(.system(size: 60))
                        .foregroundColor(.secondary.opacity(0.5))
                    Text("No recent activity")
                        .font(.title2)
                        .fontWeight(.semibold)
                    Text("Vendors you view will appear here")
                        .font(.subheadline)
                        .foregroundColor(.secondary)
                }
                .padding(.top, 100)
            } else {
                VStack(spacing: 16) {
                    // Clear All button
                    HStack {
                        Spacer()
                        Button(action: {
                            userStore.clearAllRecentActivity()
                        }) {
                            HStack(spacing: 4) {
                                Image(systemName: "trash")
                                Text("Clear All")
                            }
                            .font(.subheadline)
                            .foregroundColor(.red)
                        }
                    }
                    .padding(.horizontal)
                    
                    LazyVStack(spacing: 16) {
                        ForEach(recentVendors) { vendor in
                            HStack {
                                NavigationLink(value: vendor) {
                                    RecentActivityVendorCard(vendor: vendor)
                                }
                                .buttonStyle(.plain)
                                
                                Button(action: {
                                    userStore.removeRecentActivity(vendorId: vendor.id)
                                }) {
                                    Image(systemName: "xmark")
                                        .foregroundColor(.secondary)
                                        .padding(8)
                                }
                            }
                        }
                    }
                    .padding(.horizontal)
                }
            }
        }
        .navigationTitle("Recent Activity")
        .navigationBarTitleDisplayMode(.large)
        .navigationDestination(for: Vendor.self) { vendor in
            VendorDetailView(vendor: vendor)
                .environment(userStore)
        }
    }
}

struct RecentActivityVendorCard: View {
    let vendor: Vendor
    
    var body: some View {
        HStack(spacing: 12) {
            ZStack {
                Color(.systemGray5)
                if let photoName = vendor.photos.first {
                    Image(photoName)
                        .resizable()
                        .scaledToFill()
                } else {
                    Image(systemName: "photo")
                        .foregroundColor(.secondary)
                }
            }
            .frame(width: 100, height: 100)
            .clipped()
            .cornerRadius(12)
            
            VStack(alignment: .leading, spacing: 8) {
                Text(vendor.name)
                    .font(.headline)
                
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
        }
        .padding()
        .background(Color(.systemGray6))
        .cornerRadius(16)
    }
}

#Preview {
    NavigationStack {
        RecentActivityView()
            .environment(VendorStore())
            .environment(UserStore())
    }
}
