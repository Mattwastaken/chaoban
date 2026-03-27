//
//  HomeView.swift
//  Chaoban
//
//  Created by Smith (Matt) Thamakaison on 1/1/26.
//

import SwiftUI
import CoreLocation

struct HomeView: View {
    @Environment(VendorStore.self) private var vendorStore
    @Environment(LocationManager.self) private var locationManager
    @Environment(UserStore.self) private var userStore
    @State private var searchText = ""
    
    var favoriteVendors: [Vendor] {
        guard let user = userStore.currentUser else { return [] }
        return vendorStore.vendors.filter { vendor in
            user.favoriteVendors.contains(vendor.id) && vendor.submissionStatus == .approved
        }
    }
    
    var recentVendors: [Vendor] {
        guard let user = userStore.currentUser else { return [] }
        return user.recentActivity.compactMap { id in
            vendorStore.vendors.first { $0.id == id && $0.submissionStatus == .approved }
        }
    }
    
    var openNowVendors: [Vendor] {
        let now = Date()
        let calendar = Calendar.current
        let hour = calendar.component(.hour, from: now)
        let minute = calendar.component(.minute, from: now)
        let currentTime = String(format: "%02d:%02d", hour, minute)
        let weekday = calendar.component(.weekday, from: now)
        
        return vendorStore.vendors.filter { vendor in
            guard vendor.submissionStatus == .approved else { return false }
            let dayIndex = (weekday + 5) % 7
            let dayOfWeek = ScheduleItem.DayOfWeek.allCases[dayIndex]
            if let schedule = vendor.schedule.first(where: { $0.dayOfWeek == dayOfWeek && !$0.isClosed }) {
                return currentTime >= schedule.openTime && currentTime <= schedule.closeTime
            }
            return false
        }
    }
    
    var hiddenGems: [Vendor] {
        vendorStore.vendors.filter { $0.submissionStatus == .approved && $0.reviewCount < 50 }
            .sorted { $0.rating > $1.rating }
            .prefix(10)
            .map { $0 }
    }
    
    var hiddenGemsNearby: [Vendor] {
        guard let userLocation = locationManager.location else { 
            return Array(vendorStore.vendors.filter { $0.submissionStatus == .approved && $0.reviewCount < 50 }.prefix(10))
        }
        return vendorStore.getVendorsNearby(location: userLocation, radius: 5000)
            .filter { $0.reviewCount < 50 }
            .prefix(10)
            .map { $0 }
    }
    
    var topRatedVendors: [Vendor] {
        vendorStore.vendors.filter { $0.submissionStatus == .approved }
            .sorted { $0.rating > $1.rating }
            .prefix(10)
            .map { $0 }
    }
    
    var popularVendors: [Vendor] {
        vendorStore.vendors.filter { $0.submissionStatus == .approved }
            .sorted { $0.reviewCount > $1.reviewCount }
            .prefix(10)
            .map { $0 }
    }
    
    var trendingVendors: [Vendor] {
        vendorStore.vendors.filter { $0.submissionStatus == .approved }
            .sorted { $0.rating > $1.rating && $0.reviewCount > 10 }
            .prefix(10)
            .map { $0 }
    }
    
    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(spacing: 24) {
                    // Search Bar
                    HStack {
                        Image(systemName: "magnifyingglass")
                            .foregroundColor(.secondary)
                        TextField("Search", text: $searchText)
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
                    .padding(.horizontal)
                    
                    // Quick Sections - Favorites / History / Open Now (scrollable)
                    ScrollView(.horizontal, showsIndicators: false) {
                        HStack(spacing: 12) {
                            NavigationLink(destination: FavoritesView()
                                .environment(vendorStore)
                                .environment(userStore)
                            ) {
                                QuickPillButton(
                                    title: "Favorites",
                                    systemImage: "heart.fill",
                                    count: favoriteVendors.count
                                )
                            }
                            .buttonStyle(.plain)
                            
                            NavigationLink(destination: RecentActivityView()
                                .environment(vendorStore)
                                .environment(userStore)
                            ) {
                                QuickPillButton(
                                    title: "History",
                                    systemImage: "clock.fill",
                                    count: recentVendors.count
                                )
                            }
                            .buttonStyle(.plain)
                            
                            NavigationLink(destination: OpenNowView()
                                .environment(vendorStore)
                                .environment(userStore)
                                .environment(locationManager)
                            ) {
                                QuickPillButton(
                                    title: "Open now",
                                    systemImage: "clock.badge.checkmark",
                                    count: openNowVendors.count
                                )
                            }
                            .buttonStyle(.plain)
                        }
                        .padding(.horizontal)
                    }
                    
                    // Hidden Gems of the Week Banner
                    HiddenGemsHeroView()
                        .padding(.horizontal)
                    
                    // Explore by Category
                    VStack(alignment: .leading, spacing: 16) {
                        HStack {
                            Text("Explore by category")
                                .font(.title2)
                                .fontWeight(.bold)
                            Spacer()
                            Image(systemName: "chevron.right")
                                .foregroundColor(.secondary)
                        }
                        .padding(.horizontal)
                        
                        ScrollView(.horizontal, showsIndicators: false) {
                            HStack(spacing: 20) {
                                CategoryCircle(imageName: "category-noodles", title: "Noodles")
                                CategoryCircle(imageName: "category-grilled-fried", title: "Grilled & Fried")
                                CategoryCircle(imageName: "category-rice-plates", title: "Rice Plates")
                                CategoryCircle(imageName: "category-dessert", title: "Dessert")
                            }
                            .padding(.horizontal)
                        }
                    }
                    
                    // Hidden Gems Near You
                    VendorSectionView(
                        title: "Hidden gems near you",
                        vendors: hiddenGemsNearby,
                        userLocation: locationManager.location
                    )
                    
                    // Top Rated Vendors
                    VendorSectionView(
                        title: "Top rated vendors",
                        vendors: topRatedVendors,
                        userLocation: locationManager.location
                    )
                    
                    // Popular Vendors
                    VendorSectionView(
                        title: "Popular this week",
                        vendors: popularVendors,
                        userLocation: locationManager.location
                    )
                    
                    // Trending Vendors
                    VendorSectionView(
                        title: "Trending now",
                        vendors: trendingVendors,
                        userLocation: locationManager.location
                    )
                }
                .padding(.vertical)
            }
            .navigationBarHidden(true)
            .navigationDestination(for: Vendor.self) { vendor in
                VendorDetailView(vendor: vendor)
                    .environment(vendorStore)
                    .environment(userStore)
            }
        }
    }
}

struct VendorHomeCard: View {
    let vendor: Vendor
    let userLocation: CLLocation?
    
    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            ZStack {
                Color(.systemGray5)
                if let photoName = vendor.photos.first {
                    Image(photoName)
                        .resizable()
                        .scaledToFill()
                } else {
                    Image(systemName: "photo")
                        .font(.title)
                        .foregroundColor(.secondary)
                }
            }
            .frame(width: 200, height: 150)
            .clipped()
            .cornerRadius(12)
            
            Text(vendor.name)
                .font(.headline)
                .lineLimit(1)
                .frame(width: 200, alignment: .leading)
            
            HStack(spacing: 4) {
                Image(systemName: "star.fill")
                    .foregroundColor(.yellow)
                    .font(.caption)
                Text(String(format: "%.1f", vendor.rating))
                    .font(.subheadline)
            }
        }
        .frame(width: 200, height: 200)
    }
}

struct VendorGridCard: View {
    let vendor: Vendor
    
    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            ZStack {
                Color(.systemGray5)
                if let photoName = vendor.photos.first {
                    Image(photoName)
                        .resizable()
                        .scaledToFill()
                } else {
                    Image(systemName: "photo")
                        .font(.title2)
                        .foregroundColor(.secondary)
                }
            }
            .frame(height: 120)
            .clipped()
            .cornerRadius(12)
            
            Text(vendor.name)
                .font(.subheadline)
                .fontWeight(.semibold)
                .lineLimit(1)
            
            HStack(spacing: 4) {
                Image(systemName: "star.fill")
                    .foregroundColor(.yellow)
                    .font(.caption2)
                Text(String(format: "%.1f", vendor.rating))
                    .font(.caption)
            }
        }
        .frame(height: 170)
    }
}

struct QuickPillButton: View {
    let title: String
    let systemImage: String
    let count: Int
    
    var body: some View {
        HStack(spacing: 6) {
            Image(systemName: systemImage)
                .font(.subheadline)
                .foregroundColor(.black)
            Text(title)
                .font(.subheadline)
                .fontWeight(.semibold)
                .foregroundColor(.black)
            Text("· \(count)")
                .font(.caption)
                .foregroundColor(.secondary)
        }
        .padding(.horizontal, 12)
        .padding(.vertical, 10)
        .background(Color(.systemGray6))
        .cornerRadius(20)
    }
}

struct HiddenGemsHeroView: View {
    var body: some View {
        ZStack(alignment: .bottomLeading) {
            Image("hero-hidden-gems")
                .resizable()
                .scaledToFill()
                .frame(height: 220)
                .clipped()
                .cornerRadius(20)
            
            VStack(alignment: .leading, spacing: 4) {
                Text("Hidden Gems")
                    .font(.largeTitle)
                    .fontWeight(.bold)
                Text("of the Week")
                    .font(.largeTitle)
                    .fontWeight(.bold)
            }
            .foregroundColor(.white)
            .shadow(radius: 6)
            .padding()
        }
    }
}

struct CategoryCircle: View {
    let imageName: String
    let title: String
    
    var body: some View {
        VStack(spacing: 8) {
            Image(imageName)
                .resizable()
                .scaledToFill()
                .frame(width: 80, height: 80)
                .clipShape(Circle())
            Text(title)
                .font(.caption)
                .fontWeight(.medium)
        }
    }
}

struct LargeVendorCard: View {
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
        VStack(alignment: .leading, spacing: 0) {
            ZStack {
                Color(.systemGray5)
                if let photoName = vendor.photos.first {
                    Image(photoName)
                        .resizable()
                        .scaledToFill()
                } else {
                    Image(systemName: "photo")
                        .font(.system(size: 50))
                        .foregroundColor(.secondary)
                }
            }
            .frame(height: 200)
            .clipped()
            .cornerRadius(16, corners: [.topLeft, .topRight])
            
            VStack(alignment: .leading, spacing: 12) {
                Text(vendor.name)
                    .font(.title3)
                    .fontWeight(.bold)
                    .lineLimit(1)
                
                Text(vendor.cuisineType)
                    .font(.subheadline)
                    .foregroundColor(.secondary)
                    .lineLimit(1)
                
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
                    .lineLimit(2)
            }
            .padding()
            .frame(height: 140)
        }
        .frame(width: 320, height: 340)
        .background(Color(.systemBackground))
        .cornerRadius(16)
        .shadow(color: Color.black.opacity(0.1), radius: 10, x: 0, y: 4)
    }
}

struct VendorSectionView: View {
    let title: String
    let vendors: [Vendor]
    let userLocation: CLLocation?
    @State private var showingAll = false
    
    var body: some View {
        if !vendors.isEmpty {
            VStack(alignment: .leading, spacing: 12) {
                HStack {
                    Text(title)
                        .font(.title2)
                        .fontWeight(.bold)
                    Spacer()
                    Button(action: { showingAll = true }) {
                        Image(systemName: "chevron.right")
                            .foregroundColor(.secondary)
                    }
                }
                .padding(.horizontal)
                
                ScrollView(.horizontal, showsIndicators: false) {
                    HStack(spacing: 16) {
                        ForEach(vendors) { vendor in
                            NavigationLink(value: vendor) {
                                LargeVendorCard(vendor: vendor, userLocation: userLocation)
                            }
                            .buttonStyle(.plain)
                        }
                    }
                    .padding(.horizontal)
                }
            }
            .sheet(isPresented: $showingAll) {
                AllVendorsView(title: title, vendors: vendors)
            }
        }
    }
}

struct AllVendorsView: View {
    let title: String
    let vendors: [Vendor]
    @Environment(\.dismiss) private var dismiss
    @Environment(VendorStore.self) private var vendorStore
    @Environment(UserStore.self) private var userStore
    @Environment(LocationManager.self) private var locationManager
    
    var body: some View {
        NavigationStack {
            ScrollView {
                LazyVStack(spacing: 16) {
                    ForEach(vendors) { vendor in
                        NavigationLink(value: vendor) {
                            LargeVendorCard(vendor: vendor, userLocation: locationManager.location)
                        }
                        .buttonStyle(.plain)
                    }
                }
                .padding()
            }
            .navigationTitle(title)
            .navigationBarTitleDisplayMode(.large)
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button("Done") {
                        dismiss()
                    }
                }
            }
            .navigationDestination(for: Vendor.self) { vendor in
                VendorDetailView(vendor: vendor)
                    .environment(vendorStore)
                    .environment(userStore)
            }
        }
    }
}

#Preview {
    HomeView()
        .environment(VendorStore())
        .environment(LocationManager())
        .environment(UserStore())
}

