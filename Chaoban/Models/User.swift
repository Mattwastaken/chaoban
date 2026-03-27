//
//  User.swift
//  Chaoban
//
//  Created by Smith (Matt) Thamakaison on 1/1/26.
//

import Foundation

struct User: Identifiable, Codable, Equatable {
    let id: UUID
    var name: String
    var email: String
    var profileImage: Data?
    var bio: String
    var favoriteVendors: [UUID] // Vendor IDs
    var recentActivity: [UUID] // Vendor IDs (max 5)
    var joinedDate: Date
    
    init(id: UUID = UUID(), name: String, email: String, profileImage: Data? = nil, bio: String = "Discovering local gems", favoriteVendors: [UUID] = [], recentActivity: [UUID] = [], joinedDate: Date = Date()) {
        self.id = id
        self.name = name
        self.email = email
        self.profileImage = profileImage
        self.bio = bio
        self.favoriteVendors = favoriteVendors
        self.recentActivity = recentActivity
        self.joinedDate = joinedDate
    }
    
    static func == (lhs: User, rhs: User) -> Bool {
        return lhs.id == rhs.id &&
               lhs.name == rhs.name &&
               lhs.email == rhs.email &&
               lhs.bio == rhs.bio &&
               lhs.favoriteVendors == rhs.favoriteVendors &&
               lhs.recentActivity == rhs.recentActivity
    }
}

