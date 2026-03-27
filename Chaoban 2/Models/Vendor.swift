//
//  Vendor.swift
//  Chaoban
//
//  Created by Smith (Matt) Thamakaison on 1/1/26.
//

import Foundation
import CoreLocation

struct Vendor: Identifiable, Codable, Hashable {
    let id: UUID
    var name: String
    var description: String
    var location: Location
    var cuisineType: String
    var photos: [String] // URLs or asset names
    var menu: [MenuItem]
    var schedule: [ScheduleItem]
    var rating: Double
    var reviewCount: Int
    var cookStory: String?
    var cookName: String?
    var isVerified: Bool
    var submissionStatus: SubmissionStatus
    
    struct Location: Codable, Hashable {
        var latitude: Double
        var longitude: Double
        var address: String
        
        var coordinate: CLLocationCoordinate2D {
            CLLocationCoordinate2D(latitude: latitude, longitude: longitude)
        }
    }
    
    enum SubmissionStatus: String, Codable {
        case approved
        case pending
        case rejected
    }
}

struct MenuItem: Identifiable, Codable, Hashable {
    let id: UUID
    var name: String
    var description: String?
    var price: Double
    var currency: String
    var photo: String?
    var category: String?
}

struct ScheduleItem: Identifiable, Codable, Hashable {
    let id: UUID
    var dayOfWeek: DayOfWeek
    var openTime: String // Format: "HH:mm"
    var closeTime: String // Format: "HH:mm"
    var isClosed: Bool
    
    enum DayOfWeek: String, Codable, CaseIterable {
        case monday = "Monday"
        case tuesday = "Tuesday"
        case wednesday = "Wednesday"
        case thursday = "Thursday"
        case friday = "Friday"
        case saturday = "Saturday"
        case sunday = "Sunday"
    }
}

