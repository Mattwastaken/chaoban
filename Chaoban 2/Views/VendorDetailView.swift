//
//  VendorDetailView.swift
//  Chaoban
//
//  Created by Smith (Matt) Thamakaison on 1/1/26.
//

import SwiftUI
import MapKit
import CoreLocation

struct VendorDetailView: View {
    let vendor: Vendor
    @Environment(VendorStore.self) private var vendorStore
    @Environment(UserStore.self) private var userStore
    @Environment(\.dismiss) private var dismiss
    @State private var showingReviewSheet = false
    @State private var showingAllReviews = false
    @State private var isFavorite = false
    
    var reviews: [Review] {
        vendorStore.getReviews(for: vendor.id)
    }
    
    var averageRating: Double {
        if reviews.isEmpty {
            return vendor.rating
        }
        return reviews.map { Double($0.rating) }.reduce(0, +) / Double(reviews.count)
    }
    
    var body: some View {
        GeometryReader { geometry in
            ScrollView {
                VStack(spacing: 0) {
                    // Header image - reaches top
                    ZStack(alignment: .top) {
                        ZStack {
                            Color(.systemGray5)
                            if let heroImage = vendor.photos.first {
                                Image(heroImage)
                                    .resizable()
                                    .scaledToFill()
                            } else {
                                Image(systemName: "photo")
                                    .font(.system(size: 60))
                                    .foregroundColor(.secondary.opacity(0.5))
                            }
                        }
                        .frame(width: geometry.size.width, height: 300)
                        .clipped()
                    
                    // Top buttons overlay
                    HStack {
                        // Back button
                        Button(action: { dismiss() }) {
                            Circle()
                                .fill(Color.white.opacity(0.9))
                                .frame(width: 40, height: 40)
                                .overlay(
                                    Image(systemName: "chevron.left")
                                        .foregroundColor(.black)
                                        .font(.system(size: 16, weight: .semibold))
                                )
                        }
                        .padding(.leading, 16)
                        .padding(.top, 16)
                        
                        Spacer()
                        
                        // Share and Like buttons
                        HStack(spacing: 12) {
                            Button(action: {
                                // Share action
                                let activityVC = UIActivityViewController(
                                    activityItems: ["Check out \(vendor.name) on Chaoban!"],
                                    applicationActivities: nil
                                )
                                if let windowScene = UIApplication.shared.connectedScenes.first as? UIWindowScene,
                                   let rootViewController = windowScene.windows.first?.rootViewController {
                                    rootViewController.present(activityVC, animated: true)
                                }
                            }) {
                                Circle()
                                    .fill(Color.white.opacity(0.9))
                                    .frame(width: 40, height: 40)
                                    .overlay(
                                        Circle()
                                            .stroke(Color.black, lineWidth: 1.5)
                                    )
                                    .overlay(
                                        Image(systemName: "square.and.arrow.up")
                                            .foregroundColor(.black)
                                            .font(.system(size: 16, weight: .medium))
                                    )
                            }
                            
                            Button(action: {
                                // Toggle in userStore
                                userStore.toggleFavorite(vendorId: vendor.id)
                                // Immediately update local state
                                isFavorite = userStore.isFavorite(vendorId: vendor.id)
                            }) {
                                Circle()
                                    .fill(Color.white.opacity(0.9))
                                    .frame(width: 40, height: 40)
                                    .overlay(
                                        Circle()
                                            .stroke(Color.black, lineWidth: 1.5)
                                    )
                                    .overlay(
                                        Image(systemName: isFavorite ? "heart.fill" : "heart")
                                            .foregroundColor(isFavorite ? .red : .black)
                                            .font(.system(size: 16, weight: .medium))
                                    )
                            }
                            .buttonStyle(.plain)
                        }
                        .padding(.trailing, 16)
                        .padding(.top, 16)
                    }
                }
                .ignoresSafeArea(edges: .top)
                
                    // Main Content - White background card
                    VStack(spacing: 16) {
                        // Vendor Header Info
                        VStack(alignment: .leading, spacing: 12) {
                            Text(vendor.name)
                                .font(.system(size: 28, weight: .bold))
                                .lineLimit(2)
                                .frame(maxWidth: .infinity, alignment: .leading)
                            
                            Text(vendor.description)
                                .font(.body)
                                .foregroundColor(.secondary)
                                .lineSpacing(4)
                                .frame(maxWidth: .infinity, alignment: .leading)
                            
                            // Rating and Info Row
                            HStack(spacing: 16) {
                                // Rating with stars
                                VStack(alignment: .leading, spacing: 4) {
                                    Text(String(format: "%.2f", averageRating))
                                        .font(.title3)
                                        .fontWeight(.bold)
                                    
                                    HStack(spacing: 2) {
                                        ForEach(1...5, id: \.self) { star in
                                            Image(systemName: star <= Int(averageRating.rounded()) ? "star.fill" : "star")
                                                .foregroundColor(.yellow)
                                                .font(.caption)
                                        }
                                    }
                                }
                                
                                // Guest Favorite Badge
                                HStack(spacing: 4) {
                                    Image(systemName: "leaf.fill")
                                        .foregroundColor(.green)
                                        .font(.caption)
                                    Text("Guest favorite")
                                        .font(.caption)
                                        .foregroundColor(.secondary)
                                }
                                
                                // Review Count
                                Text("\(reviews.count) Reviews")
                                    .font(.caption)
                                    .foregroundColor(.secondary)
                                
                                Spacer()
                            }
                            
                            // Tag Pills
                            ScrollView(.horizontal, showsIndicators: false) {
                                HStack(spacing: 8) {
                                    TagPill(icon: "flame.fill", text: "Spicy")
                                    TagPill(icon: "leaf.fill", text: "Vegan Options")
                                    TagPill(icon: "person.fill.checkmark", text: "Local Favorite")
                                }
                            }
                        }
                        .frame(maxWidth: geometry.size.width)
                        .padding(.horizontal, 16)
                        .padding(.top, 16)
                    
                        Divider()
                            .padding(.horizontal, 16)
                        
                        // Menu Section
                        VStack(alignment: .leading, spacing: 12) {
                            HStack {
                                Text("Menu")
                                    .font(.title2)
                                    .fontWeight(.bold)
                                Spacer()
                                Image(systemName: "chevron.right")
                                    .foregroundColor(.secondary)
                                    .font(.caption)
                            }
                            .padding(.horizontal, 16)
                            
                            ScrollView(.horizontal, showsIndicators: false) {
                                HStack(spacing: 12) {
                                    ForEach(vendor.menu) { item in
                                        MenuItemCard(item: item)
                                    }
                                }
                                .padding(.horizontal, 16)
                            }
                            .frame(width: geometry.size.width)
                        }
                        .padding(.vertical, 12)
                        
                        Divider()
                            .padding(.horizontal, 16)
                        
                        // Schedule Section
                        VStack(alignment: .leading, spacing: 12) {
                            Text("Opening Hours")
                                .font(.title2)
                                .fontWeight(.bold)
                                .padding(.horizontal, 16)
                            
                            VStack(spacing: 0) {
                                ForEach(vendor.schedule) { schedule in
                                    ScheduleRow(schedule: schedule)
                                }
                            }
                            .frame(maxWidth: geometry.size.width)
                            .padding(.horizontal, 16)
                        }
                        .padding(.vertical, 12)
                        
                        Divider()
                            .padding(.horizontal, 16)
                        
                        // Location Map - Tappable
                        VStack(alignment: .leading, spacing: 12) {
                            Text("Location")
                                .font(.title2)
                                .fontWeight(.bold)
                                .padding(.horizontal, 16)
                            
                            Button(action: {
                                openInMaps()
                            }) {
                                let staticRegion = MKCoordinateRegion(
                                    center: vendor.location.coordinate,
                                    span: MKCoordinateSpan(latitudeDelta: 0.01, longitudeDelta: 0.01)
                                )
                                Map(initialPosition: .region(staticRegion)) {
                                    Annotation(vendor.name, coordinate: vendor.location.coordinate) {
                                        Image(systemName: "mappin.circle.fill")
                                            .foregroundColor(.red)
                                            .font(.title)
                                    }
                                }
                                .allowsHitTesting(false)
                                .frame(width: geometry.size.width - 32, height: 200)
                                .cornerRadius(12)
                                .overlay(
                                    VStack {
                                        Spacer()
                                        HStack {
                                            Spacer()
                                            HStack(spacing: 6) {
                                                Image(systemName: "arrow.triangle.turn.up.right.diamond")
                                                    .font(.caption)
                                                Text("Get Directions")
                                                    .font(.caption)
                                                    .fontWeight(.semibold)
                                            }
                                            .padding(.horizontal, 12)
                                            .padding(.vertical, 8)
                                            .background(Color.black)
                                            .foregroundColor(.white)
                                            .cornerRadius(16)
                                            .padding(8)
                                        }
                                    }
                                )
                            }
                            .buttonStyle(.plain)
                            .padding(.horizontal, 16)
                            
                            Text(vendor.location.address)
                                .font(.caption)
                                .foregroundColor(.secondary)
                                .padding(.horizontal, 16)
                                .lineLimit(2)
                                .frame(maxWidth: .infinity, alignment: .leading)
                        }
                        .frame(maxWidth: geometry.size.width)
                        .padding(.vertical, 12)
                        
                        Divider()
                            .padding(.horizontal, 16)
                        
                        // Cook Story
                        if let cookStory = vendor.cookStory, let cookName = vendor.cookName {
                            VStack(alignment: .leading, spacing: 12) {
                                Text("Meet \(cookName)")
                                    .font(.title2)
                                    .fontWeight(.bold)
                                    .padding(.horizontal, 16)
                                
                                Text(cookStory)
                                    .font(.body)
                                    .lineSpacing(4)
                                    .padding(.horizontal, 16)
                                    .frame(maxWidth: .infinity, alignment: .leading)
                            }
                            .frame(maxWidth: geometry.size.width)
                            .padding(.vertical, 12)
                            
                            Divider()
                                .padding(.horizontal, 16)
                        }
                        
                        // Reviews Section
                        VStack(alignment: .leading, spacing: 12) {
                            HStack {
                                Text("Reviews")
                                    .font(.title2)
                                    .fontWeight(.bold)
                                
                                Spacer()
                                
                                Button(action: { showingReviewSheet = true }) {
                                    HStack(spacing: 4) {
                                        Image(systemName: "square.and.pencil")
                                            .font(.caption)
                                        Text("Write a review")
                                            .font(.caption)
                                    }
                                    .foregroundColor(.black)
                                    .padding(.horizontal, 10)
                                    .padding(.vertical, 6)
                                    .background(Color(.systemGray6))
                                    .cornerRadius(8)
                                }
                            }
                            .padding(.horizontal, 16)
                            
                            if reviews.isEmpty {
                                VStack(spacing: 12) {
                                    Image(systemName: "message")
                                        .font(.system(size: 40))
                                        .foregroundColor(.secondary.opacity(0.5))
                                    Text("No reviews yet")
                                        .font(.headline)
                                        .foregroundColor(.secondary)
                                    Text("Be the first to review!")
                                        .font(.caption)
                                        .foregroundColor(.secondary)
                                }
                                .frame(maxWidth: .infinity)
                                .padding(.vertical, 30)
                            } else {
                                VStack(spacing: 12) {
                                    ForEach(reviews.prefix(3)) { review in
                                        ReviewCard(review: review)
                                            .frame(maxWidth: geometry.size.width - 32)
                                    }
                                    
                                    if reviews.count > 3 {
                                        Button(action: { showingAllReviews = true }) {
                                            Text("View all \(reviews.count) reviews")
                                                .font(.subheadline)
                                                .fontWeight(.semibold)
                                                .foregroundColor(.black)
                                                .frame(maxWidth: .infinity)
                                                .padding(.vertical, 12)
                                                .background(Color(.systemGray6))
                                                .cornerRadius(12)
                                        }
                                        .padding(.horizontal, 16)
                                    }
                                }
                                .padding(.horizontal, 16)
                            }
                        }
                        .frame(maxWidth: geometry.size.width)
                        .padding(.vertical, 12)
                        
                        // Bottom spacing
                        Rectangle()
                            .fill(Color.clear)
                            .frame(height: 40)
                    }
                    .frame(maxWidth: geometry.size.width)
                    .background(Color(.systemBackground))
                    .cornerRadius(20, corners: [.topLeft, .topRight])
                }
            }
        }
        .navigationBarHidden(true)
        .onAppear {
            // Sync favorite state from userStore
            isFavorite = userStore.isFavorite(vendorId: vendor.id)
            // Add to recent activity
            userStore.addRecentActivity(vendorId: vendor.id)
        }
        .onChange(of: userStore.currentUser?.favoriteVendors.count) { oldValue, newValue in
            // Update favorite state when favorites list changes
            isFavorite = userStore.isFavorite(vendorId: vendor.id)
        }
        .onChange(of: userStore.currentUser?.recentActivity) { oldValue, newValue in
            // Force view refresh when recent activity changes
        }
        .sheet(isPresented: $showingReviewSheet) {
            AddReviewView(vendor: vendor)
                .environment(vendorStore)
        }
        .sheet(isPresented: $showingAllReviews) {
            AllReviewsView(vendor: vendor, reviews: reviews)
                .environment(vendorStore)
        }
    }
    
    private func openInMaps() {
        let coordinate = vendor.location.coordinate
        let location = CLLocation(latitude: coordinate.latitude, longitude: coordinate.longitude)
        
        // Use the location-based initializer with nil address (optional parameter)
        let mapItem = MKMapItem(location: location, address: nil)
        mapItem.name = vendor.name
        mapItem.openInMaps(launchOptions: [MKLaunchOptionsDirectionsModeKey: MKLaunchOptionsDirectionsModeWalking])
    }
}

struct TagPill: View {
    let icon: String
    let text: String
    
    var body: some View {
        HStack(spacing: 4) {
            Image(systemName: icon)
                .font(.caption2)
            Text(text)
                .font(.caption)
        }
        .foregroundColor(.black)
        .padding(.horizontal, 12)
        .padding(.vertical, 6)
        .background(Color(.systemGray6))
        .cornerRadius(20)
    }
}

struct MenuItemCard: View {
    let item: MenuItem
    
    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            RoundedRectangle(cornerRadius: 12)
                .fill(Color(.systemGray5))
                .frame(width: 140, height: 140)
                .overlay(
                    Image(systemName: "fork.knife")
                        .font(.title)
                        .foregroundColor(.secondary)
                )
            
            VStack(alignment: .leading, spacing: 4) {
                Text(item.name)
                    .font(.headline)
                    .lineLimit(1)
                
                if let description = item.description {
                    Text(description)
                        .font(.caption)
                        .foregroundColor(.secondary)
                        .lineLimit(2)
                        .fixedSize(horizontal: false, vertical: true)
                }
                
                Text("\(item.price, specifier: "%.0f") \(item.currency)")
                    .font(.subheadline)
                    .fontWeight(.bold)
                    .foregroundColor(.black)
            }
            .frame(width: 140)
        }
        .frame(width: 140)
    }
}

struct ScheduleRow: View {
    let schedule: ScheduleItem
    
    var body: some View {
        HStack {
            Text(schedule.dayOfWeek.rawValue)
                .font(.body)
                .frame(width: 120, alignment: .leading)
            
            if schedule.isClosed {
                Text("Closed")
                    .foregroundColor(.secondary)
                    .font(.body)
            } else {
                Text("\(schedule.openTime) - \(schedule.closeTime)")
                    .font(.body)
            }
            
            Spacer()
        }
        .padding(.vertical, 8)
    }
}

struct ReviewCard: View {
    let review: Review
    
    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            HStack {
                Circle()
                    .fill(Color(.systemGray5))
                    .frame(width: 40, height: 40)
                    .overlay(
                        Text(String(review.userName.prefix(1)))
                            .font(.headline)
                            .foregroundColor(.black)
                    )
                
                VStack(alignment: .leading, spacing: 4) {
                    Text(review.userName)
                        .font(.headline)
                    
                    Text(review.date, style: .date)
                        .font(.caption)
                        .foregroundColor(.secondary)
                }
                
                Spacer()
                
                HStack(spacing: 4) {
                    ForEach(1...5, id: \.self) { star in
                        Image(systemName: star <= review.rating ? "star.fill" : "star")
                            .foregroundColor(star <= review.rating ? .yellow : .gray.opacity(0.3))
                            .font(.caption)
                    }
                }
            }
            
            Text(review.comment)
                .font(.body)
                .fixedSize(horizontal: false, vertical: true)
        }
        .padding()
        .background(Color(.systemGray6))
        .cornerRadius(16)
    }
}

struct AllReviewsView: View {
    let vendor: Vendor
    let reviews: [Review]
    @Environment(VendorStore.self) private var vendorStore
    @Environment(\.dismiss) private var dismiss
    
    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(spacing: 16) {
                    ForEach(reviews) { review in
                        ReviewCard(review: review)
                    }
                }
                .padding()
            }
            .navigationTitle("All Reviews")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button("Done") {
                        dismiss()
                    }
                }
            }
        }
    }
}

#Preview {
    NavigationStack {
        VendorDetailView(vendor: VendorStore().vendors[0])
            .environment(VendorStore())
            .environment(UserStore())
    }
}
