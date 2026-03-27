//
//  VendorSubmission.swift
//  Chaoban
//
//  Created by Smith (Matt) Thamakaison on 1/1/26.
//

import Foundation
import UIKit

struct VendorSubmission: Identifiable, Codable {
    let id: UUID
    var name: String
    var description: String
    var location: Vendor.Location
    var cuisineType: String
    var photos: [Data] // Image data
    var contactInfo: String?
    var submittedBy: String
    var submittedDate: Date
    var status: Vendor.SubmissionStatus
    
    init(id: UUID = UUID(), name: String, description: String, location: Vendor.Location, cuisineType: String, photos: [Data] = [], contactInfo: String? = nil, submittedBy: String, submittedDate: Date = Date(), status: Vendor.SubmissionStatus = .pending) {
        self.id = id
        self.name = name
        self.description = description
        self.location = location
        self.cuisineType = cuisineType
        self.photos = photos
        self.contactInfo = contactInfo
        self.submittedBy = submittedBy
        self.submittedDate = submittedDate
        self.status = status
    }
}

