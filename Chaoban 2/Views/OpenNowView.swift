//
//  OpenNowView.swift
//  Chaoban
//
//  Created by Smith (Matt) Thamakaison on 1/1/26.
//

import SwiftUI

struct OpenNowView: View {
    @Environment(VendorStore.self) private var vendorStore
    @Environment(UserStore.self) private var userStore
    @Environment(LocationManager.self) private var locationManager
    
    var openNowVendors: [Vendor] {
        let now = Date()
        let calendar = Calendar.current
        let hour = calendar.component(.hour, from: now)
        let minute = calendar.component(.minute, from: now)
        let currentTime = String(format: "%02d:%02d", hour, minute)
        let weekday = calendar.component(.weekday, from: now)
        
        return vendorStore.vendors.filter { vendor in
            guard vendor.submissionStatus == .approved else { return false }
            let dayIndex = (weekday + 5) % 7 // Convert to Monday = 0
            let dayOfWeek = ScheduleItem.DayOfWeek.allCases[dayIndex]
            if let schedule = vendor.schedule.first(where: { $0.dayOfWeek == dayOfWeek && !$0.isClosed }) {
                return currentTime >= schedule.openTime && currentTime <= schedule.closeTime
            }
            return false
        }
    }
    
    var body: some View {
        ScrollView {
            if openNowVendors.isEmpty {
                VStack(spacing: 16) {
                    Image(systemName: "clock.badge.checkmark")
                        .font(.system(size: 60))
                        .foregroundColor(.secondary.opacity(0.5))
                    Text("No vendors open now")
                        .font(.title2)
                        .fontWeight(.semibold)
                    Text("Check back later for open vendors")
                        .font(.subheadline)
                        .foregroundColor(.secondary)
                }
                .padding(.top, 100)
            } else {
                LazyVStack(spacing: 16) {
                    ForEach(openNowVendors) { vendor in
                        NavigationLink(value: vendor) {
                            LargeVendorCard(vendor: vendor, userLocation: locationManager.location)
                        }
                        .buttonStyle(.plain)
                    }
                }
                .padding()
            }
        }
        .navigationTitle("Open Now")
        .navigationBarTitleDisplayMode(.large)
        .navigationDestination(for: Vendor.self) { vendor in
            VendorDetailView(vendor: vendor)
                .environment(vendorStore)
                .environment(userStore)
        }
    }
}

#Preview {
    NavigationStack {
        OpenNowView()
            .environment(VendorStore())
            .environment(UserStore())
            .environment(LocationManager())
    }
}

