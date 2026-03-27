//
//  Story.swift
//  Chaoban
//
//  Created by Smith (Matt) Thamakaison on 1/1/26.
//

import Foundation

struct Story: Identifiable, Codable, Hashable {
    let id: UUID
    var vendorId: UUID
    var title: String
    var content: String
    var photos: [String]
    var cookName: String
    var recipe: Recipe?
    var date: Date
    
    struct Recipe: Codable, Hashable {
        var name: String
        var ingredients: [String]
        var instructions: [String]
        var cookingTime: String?
        var servings: Int?
    }
}

