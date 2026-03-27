//
//  MainTabView.swift
//  Chaoban
//
//  Created by Smith (Matt) Thamakaison on 1/1/26.
//

import SwiftUI
import UIKit

struct MainTabView: View {
    @State private var vendorStore = VendorStore()
    @State private var locationManager = LocationManager()
    @State private var userStore = UserStore()
    
    var body: some View {
        TabView {
            HomeView()
                .tabItem {
                    Label("Home", systemImage: "house.fill")
                }
                .environment(vendorStore)
                .environment(locationManager)
                .environment(userStore)
            
            ExploreView()
                .tabItem {
                    Label("Explore", systemImage: "magnifyingglass")
                }
                .environment(vendorStore)
                .environment(locationManager)
                .environment(userStore)
            
            MapView()
                .tabItem {
                    Label("Map", systemImage: "map.fill")
                }
                .environment(vendorStore)
                .environment(locationManager)
                .environment(userStore)
            
            NotificationsView()
                .tabItem {
                    Label("Notifications", systemImage: "bell.fill")
                }
            
            ProfileView()
                .tabItem {
                    Label("Profile", systemImage: "person.fill")
                }
                .environment(vendorStore)
                .environment(locationManager)
                .environment(userStore)
        }
        .tint(.black)
        .onAppear {
            locationManager.requestLocationPermission()
            locationManager.startLocationUpdates()
            
            // Configure tab bar appearance
            let appearance = UITabBarAppearance()
            appearance.configureWithOpaqueBackground()
            appearance.backgroundColor = UIColor.systemBackground
            UITabBar.appearance().standardAppearance = appearance
            UITabBar.appearance().scrollEdgeAppearance = appearance
        }
    }
}

#Preview {
    MainTabView()
}
