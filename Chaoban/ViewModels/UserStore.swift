//
//  UserStore.swift
//  Chaoban
//
//  Created by Smith (Matt) Thamakaison on 1/1/26.
//

import Foundation
import Observation

@Observable
class UserStore {
    var currentUser: User?
    var isAuthenticated: Bool = false
    
    func signIn(name: String, email: String) {
        currentUser = User(name: name, email: email)
        isAuthenticated = true
    }
    
    func signOut() {
        currentUser = nil
        isAuthenticated = false
    }
    
    func toggleFavorite(vendorId: UUID) {
        guard var user = currentUser else { return }
        if user.favoriteVendors.contains(vendorId) {
            user.favoriteVendors.removeAll { $0 == vendorId }
        } else {
            user.favoriteVendors.append(vendorId)
        }
        // Force update by creating a new user instance to trigger observation
        currentUser = User(
            id: user.id,
            name: user.name,
            email: user.email,
            profileImage: user.profileImage,
            bio: user.bio,
            favoriteVendors: user.favoriteVendors,
            recentActivity: user.recentActivity,
            joinedDate: user.joinedDate
        )
    }
    
    func isFavorite(vendorId: UUID) -> Bool {
        guard let user = currentUser else { return false }
        return user.favoriteVendors.contains(vendorId)
    }
    
    func addRecentActivity(vendorId: UUID) {
        guard var user = currentUser else { return }
        // Remove if already exists
        user.recentActivity.removeAll { $0 == vendorId }
        // Add to front
        user.recentActivity.insert(vendorId, at: 0)
        // Keep only 5 most recent
        if user.recentActivity.count > 5 {
            user.recentActivity = Array(user.recentActivity.prefix(5))
        }
        // Force update by reassigning
        currentUser = user
    }
    
    func removeRecentActivity(vendorId: UUID) {
        guard var user = currentUser else { return }
        user.recentActivity.removeAll { $0 == vendorId }
        currentUser = user
    }
    
    func clearAllRecentActivity() {
        guard var user = currentUser else { return }
        user.recentActivity = []
        currentUser = user
    }
}

