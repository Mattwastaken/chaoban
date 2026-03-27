//
//  FavoritesView.swift
//  Chaoban
//
//  Created by Smith (Matt) Thamakaison on 1/1/26.
//

import SwiftUI

struct FavoritesView: View {
    @Environment(VendorStore.self) private var vendorStore
    @Environment(UserStore.self) private var userStore
    
    var favoriteVendors: [Vendor] {
        guard let user = userStore.currentUser else { return [] }
        return vendorStore.vendors.filter { vendor in
            user.favoriteVendors.contains(vendor.id) && vendor.submissionStatus == .approved
        }
    }
    
    var body: some View {
        ScrollView {
            if favoriteVendors.isEmpty {
                VStack(spacing: 16) {
                    Image(systemName: "heart")
                        .font(.system(size: 60))
                        .foregroundColor(.secondary.opacity(0.5))
                    Text("No favorites yet")
                        .font(.title2)
                        .fontWeight(.semibold)
                    Text("Start liking vendors to see them here")
                        .font(.subheadline)
                        .foregroundColor(.secondary)
                }
                .padding(.top, 100)
            } else {
                LazyVStack(spacing: 16) {
                    ForEach(favoriteVendors) { vendor in
                        NavigationLink(value: vendor) {
                            FavoriteVendorCard(vendor: vendor)
                        }
                        .buttonStyle(.plain)
                    }
                }
                .padding()
            }
        }
        .navigationTitle("My Favorites")
        .navigationBarTitleDisplayMode(.large)
        .navigationDestination(for: Vendor.self) { vendor in
            VendorDetailView(vendor: vendor)
                .environment(userStore)
        }
    }
}

struct FavoriteVendorCard: View {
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
        FavoritesView()
            .environment(VendorStore())
            .environment(UserStore())
    }
}

