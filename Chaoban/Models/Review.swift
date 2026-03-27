//
//  Review.swift
//  Chaoban
//
//  Created by Smith (Matt) Thamakaison on 1/1/26.
//

import Foundation

struct Review: Identifiable, Codable, Hashable {
    let id: UUID
    var vendorId: UUID
    var userId: String
    var userName: String
    var rating: Int // 1-5
    var comment: String
    var photos: [String]
    var date: Date
    var helpfulCount: Int
    
    init(id: UUID = UUID(), vendorId: UUID, userId: String, userName: String, rating: Int, comment: String, photos: [String] = [], date: Date = Date(), helpfulCount: Int = 0) {
        self.id = id
        self.vendorId = vendorId
        self.userId = userId
        self.userName = userName
        self.rating = rating
        self.comment = comment
        self.photos = photos
        self.date = date
        self.helpfulCount = helpfulCount
    }
}

