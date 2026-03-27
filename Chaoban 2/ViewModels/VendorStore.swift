//
//  VendorStore.swift
//  Chaoban
//
//  Created by Smith (Matt) Thamakaison on 1/1/26.
//

import Foundation
import CoreLocation
import Observation

@Observable
class VendorStore {
    var vendors: [Vendor] = []
    var reviews: [Review] = []
    var stories: [Story] = []
    var submissions: [VendorSubmission] = []
    var userLocation: CLLocation?
    
    init() {
        loadSampleData()
    }
    
    func loadSampleData() {
        // Sample vendors for Thailand - Adding many more for scrolling
        vendors = [
            Vendor(
                id: UUID(),
                name: "Mae Yai's Noodle Shop",
                description: "Authentic pad thai made with a secret family recipe passed down for generations. Located in the heart of Sukhumvit, this stall has been serving locals for over 30 years.",
                location: Vendor.Location(latitude: 13.7563, longitude: 100.5018, address: "Soi 38, Sukhumvit Road, Bangkok"),
                cuisineType: "Noodles",
                photos: ["vendor-mae-yai-hero"],
                menu: [
                    MenuItem(id: UUID(), name: "Pad Thai", description: "Classic stir-fried noodles", price: 50, currency: "THB", category: "Noodles"),
                    MenuItem(id: UUID(), name: "Pad See Ew", description: "Wide rice noodles with soy sauce", price: 45, currency: "THB", category: "Noodles"),
                    MenuItem(id: UUID(), name: "Pad Kee Mao", description: "Drunken noodles with basil", price: 55, currency: "THB", category: "Noodles")
                ],
                schedule: createWeeklySchedule(openTime: "17:00", closeTime: "22:00"),
                rating: 4.8,
                reviewCount: 127,
                cookStory: "Auntie Nok has been making pad thai for over 30 years, using the same recipe her grandmother taught her. She wakes up at 4 AM every day to prepare fresh ingredients.",
                cookName: "Auntie Nok",
                isVerified: true,
                submissionStatus: .approved
            ),
            Vendor(
                id: UUID(),
                name: "Uncle Somchai's Mango Sticky Rice",
                description: "The sweetest mango sticky rice in all of Bangkok, made fresh daily with locally sourced mangoes from Chachoengsao province.",
                location: Vendor.Location(latitude: 13.7500, longitude: 100.5000, address: "Chatuchak Weekend Market, Bangkok"),
                cuisineType: "Dessert",
                photos: ["vendor-mango-sticky-rice"],
                menu: [
                    MenuItem(id: UUID(), name: "Mango Sticky Rice", description: "Sweet sticky rice with fresh mango", price: 60, currency: "THB", category: "Dessert"),
                    MenuItem(id: UUID(), name: "Coconut Ice Cream", description: "Homemade coconut ice cream", price: 40, currency: "THB", category: "Dessert")
                ],
                schedule: [
                    ScheduleItem(id: UUID(), dayOfWeek: .saturday, openTime: "09:00", closeTime: "18:00", isClosed: false),
                    ScheduleItem(id: UUID(), dayOfWeek: .sunday, openTime: "09:00", closeTime: "18:00", isClosed: false),
                    ScheduleItem(id: UUID(), dayOfWeek: .monday, openTime: "09:00", closeTime: "18:00", isClosed: true),
                    ScheduleItem(id: UUID(), dayOfWeek: .tuesday, openTime: "09:00", closeTime: "18:00", isClosed: true),
                    ScheduleItem(id: UUID(), dayOfWeek: .wednesday, openTime: "09:00", closeTime: "18:00", isClosed: true),
                    ScheduleItem(id: UUID(), dayOfWeek: .thursday, openTime: "09:00", closeTime: "18:00", isClosed: true),
                    ScheduleItem(id: UUID(), dayOfWeek: .friday, openTime: "09:00", closeTime: "18:00", isClosed: true)
                ],
                rating: 4.9,
                reviewCount: 89,
                cookStory: "Uncle Somchai sources the best mangoes from his hometown in Chachoengsao province. His sticky rice recipe uses traditional methods passed down through generations.",
                cookName: "Uncle Somchai",
                isVerified: true,
                submissionStatus: .approved
            ),
            Vendor(
                id: UUID(),
                name: "Grandma Yai's Tom Yum Goong",
                description: "Authentic tom yum soup with the perfect balance of spicy, sour, and sweet flavors. A family recipe perfected over 40 years.",
                location: Vendor.Location(latitude: 13.7520, longitude: 100.4920, address: "Yaowarat Road, Chinatown, Bangkok"),
                cuisineType: "Soup",
                photos: ["vendor-tom-yum"],
                menu: [
                    MenuItem(id: UUID(), name: "Tom Yum Goong", description: "Spicy shrimp soup", price: 80, currency: "THB", category: "Soup"),
                    MenuItem(id: UUID(), name: "Tom Kha Gai", description: "Coconut chicken soup", price: 75, currency: "THB", category: "Soup"),
                    MenuItem(id: UUID(), name: "Tom Yum Noodles", description: "Tom yum with noodles", price: 70, currency: "THB", category: "Soup")
                ],
                schedule: createWeeklySchedule(openTime: "10:00", closeTime: "20:00"),
                rating: 4.7,
                reviewCount: 203,
                cookStory: "Grandma Yai started this stall 40 years ago with just a cart. Her tom yum recipe is legendary in the neighborhood.",
                cookName: "Grandma Yai",
                isVerified: true,
                submissionStatus: .approved
            ),
            Vendor(
                id: UUID(),
                name: "Sister Mali's Som Tam",
                description: "Fresh papaya salad made to order with your preferred spice level. Watch as she pounds the ingredients fresh in front of you.",
                location: Vendor.Location(latitude: 13.7450, longitude: 100.4980, address: "Or Tor Kor Market, Bangkok"),
                cuisineType: "Isan Food",
                photos: ["vendor-som-tam"],
                menu: [
                    MenuItem(id: UUID(), name: "Som Tam Thai", description: "Papaya salad Thai style", price: 40, currency: "THB", category: "Salad"),
                    MenuItem(id: UUID(), name: "Som Tam Pu", description: "Papaya salad with crab", price: 50, currency: "THB", category: "Salad"),
                    MenuItem(id: UUID(), name: "Grilled Chicken", description: "Marinated grilled chicken", price: 80, currency: "THB", category: "Grilled")
                ],
                schedule: createWeeklySchedule(openTime: "08:00", closeTime: "19:00"),
                rating: 4.6,
                reviewCount: 156,
                cookStory: "Sister Mali learned to make som tam from her mother in Isan. She brings the authentic northeastern flavors to Bangkok.",
                cookName: "Sister Mali",
                isVerified: true,
                submissionStatus: .approved
            ),
            Vendor(
                id: UUID(),
                name: "Uncle Boon's Boat Noodles",
                description: "Rich, flavorful boat noodles served in traditional small bowls. A taste of authentic Thai boat noodle culture.",
                location: Vendor.Location(latitude: 13.7580, longitude: 100.5020, address: "Victory Monument, Bangkok"),
                cuisineType: "Noodles",
                photos: ["vendor-boat-noodles"],
                menu: [
                    MenuItem(id: UUID(), name: "Boat Noodles (Beef)", description: "Traditional boat noodles with beef", price: 15, currency: "THB", category: "Noodles"),
                    MenuItem(id: UUID(), name: "Boat Noodles (Pork)", description: "Traditional boat noodles with pork", price: 15, currency: "THB", category: "Noodles"),
                    MenuItem(id: UUID(), name: "Pork Skewers", description: "Grilled pork skewers", price: 30, currency: "THB", category: "Grilled")
                ],
                schedule: createWeeklySchedule(openTime: "07:00", closeTime: "15:00"),
                rating: 4.5,
                reviewCount: 342,
                cookStory: "Uncle Boon has been serving boat noodles since 1985. His secret broth recipe comes from his grandfather who was a boat noodle vendor on the canals.",
                cookName: "Uncle Boon",
                isVerified: true,
                submissionStatus: .approved
            ),
            Vendor(
                id: UUID(),
                name: "Auntie Lek's Roti",
                description: "Freshly made roti with various sweet and savory fillings. Watch the dough being expertly stretched and cooked to perfection.",
                location: Vendor.Location(latitude: 13.7480, longitude: 100.4950, address: "Khao San Road, Bangkok"),
                cuisineType: "Dessert",
                photos: ["vendor-roti"],
                menu: [
                    MenuItem(id: UUID(), name: "Roti with Banana", description: "Roti with sliced banana and condensed milk", price: 35, currency: "THB", category: "Dessert"),
                    MenuItem(id: UUID(), name: "Roti with Egg", description: "Roti with egg", price: 30, currency: "THB", category: "Savory"),
                    MenuItem(id: UUID(), name: "Roti with Chocolate", description: "Roti with chocolate and condensed milk", price: 40, currency: "THB", category: "Dessert")
                ],
                schedule: createWeeklySchedule(openTime: "18:00", closeTime: "02:00"),
                rating: 4.8,
                reviewCount: 278,
                cookStory: "Auntie Lek learned to make roti from her mother-in-law who came from southern Thailand. She's been perfecting her technique for 25 years.",
                cookName: "Auntie Lek",
                isVerified: true,
                submissionStatus: .approved
            ),
            Vendor(
                id: UUID(),
                name: "Brother Wichai's Grilled Pork",
                description: "Juicy, marinated grilled pork neck (kor moo yang) served with sticky rice and spicy dipping sauce. A northeastern specialty.",
                location: Vendor.Location(latitude: 13.7540, longitude: 100.5040, address: "Wat Saket Area, Bangkok"),
                cuisineType: "Isan Food",
                photos: [],
                menu: [
                    MenuItem(id: UUID(), name: "Grilled Pork Neck", description: "Marinated grilled pork neck", price: 120, currency: "THB", category: "Grilled"),
                    MenuItem(id: UUID(), name: "Sticky Rice", description: "Steamed sticky rice", price: 15, currency: "THB", category: "Side"),
                    MenuItem(id: UUID(), name: "Grilled Chicken", description: "Marinated grilled chicken", price: 100, currency: "THB", category: "Grilled")
                ],
                schedule: createWeeklySchedule(openTime: "16:00", closeTime: "22:00"),
                rating: 4.7,
                reviewCount: 189,
                cookStory: "Brother Wichai uses a secret family marinade recipe that includes lemongrass, garlic, and local herbs. His grilled pork is known throughout the neighborhood.",
                cookName: "Brother Wichai",
                isVerified: true,
                submissionStatus: .approved
            ),
            Vendor(
                id: UUID(),
                name: "Auntie Noi's Kanom Krok",
                description: "Fresh coconut pancakes made in traditional cast-iron pans. Sweet, crispy outside with soft, creamy center.",
                location: Vendor.Location(latitude: 13.7525, longitude: 100.5015, address: "Siam Paragon Food Court, Bangkok"),
                cuisineType: "Thai Dessert",
                photos: [],
                menu: [
                    MenuItem(id: UUID(), name: "Kanom Krok (Original)", description: "Traditional coconut pancakes", price: 30, currency: "THB", category: "Dessert"),
                    MenuItem(id: UUID(), name: "Kanom Krok (Taro)", description: "Coconut pancakes with taro", price: 35, currency: "THB", category: "Dessert"),
                    MenuItem(id: UUID(), name: "Kanom Krok (Pandan)", description: "Coconut pancakes with pandan", price: 35, currency: "THB", category: "Dessert")
                ],
                schedule: createWeeklySchedule(openTime: "10:00", closeTime: "21:00"),
                rating: 4.6,
                reviewCount: 421,
                cookStory: "Auntie Noi has been making kanom krok for 20 years. She uses only fresh coconut milk and follows her grandmother's traditional recipe.",
                cookName: "Auntie Noi",
                isVerified: true,
                submissionStatus: .approved
            ),
            Vendor(
                id: UUID(),
                name: "Uncle Somsak's Khao Man Gai",
                description: "Hainanese chicken rice with perfectly cooked chicken and aromatic rice. Served with homemade chili sauce and clear soup.",
                location: Vendor.Location(latitude: 13.7470, longitude: 100.4990, address: "Ratchadamri Road, Bangkok"),
                cuisineType: "Rice Dishes",
                photos: [],
                menu: [
                    MenuItem(id: UUID(), name: "Khao Man Gai", description: "Chicken rice", price: 60, currency: "THB", category: "Rice"),
                    MenuItem(id: UUID(), name: "Khao Man Gai (Breast)", description: "Chicken rice with breast meat", price: 65, currency: "THB", category: "Rice"),
                    MenuItem(id: UUID(), name: "Extra Chicken", description: "Additional chicken", price: 30, currency: "THB", category: "Add-on")
                ],
                schedule: createWeeklySchedule(openTime: "07:00", closeTime: "15:00"),
                rating: 4.9,
                reviewCount: 567,
                cookStory: "Uncle Somsak learned the art of making khao man gai from his father who learned it from Chinese immigrants. His rice is cooked in chicken stock with garlic and ginger.",
                cookName: "Uncle Somsak",
                isVerified: true,
                submissionStatus: .approved
            ),
            Vendor(
                id: UUID(),
                name: "Sister Pim's Guay Teow",
                description: "Fresh rice noodles in rich, aromatic broth. Choose your noodles, meat, and toppings. A Bangkok breakfast favorite.",
                location: Vendor.Location(latitude: 13.7530, longitude: 100.4970, address: "Pratunam Market, Bangkok"),
                cuisineType: "Noodles",
                photos: [],
                menu: [
                    MenuItem(id: UUID(), name: "Guay Teow (Beef)", description: "Rice noodles with beef", price: 50, currency: "THB", category: "Noodles"),
                    MenuItem(id: UUID(), name: "Guay Teow (Pork)", description: "Rice noodles with pork", price: 45, currency: "THB", category: "Noodles"),
                    MenuItem(id: UUID(), name: "Guay Teow (Seafood)", description: "Rice noodles with seafood", price: 65, currency: "THB", category: "Noodles")
                ],
                schedule: createWeeklySchedule(openTime: "06:00", closeTime: "14:00"),
                rating: 4.5,
                reviewCount: 312,
                cookStory: "Sister Pim wakes up at 3 AM every day to prepare her broth. She simmers bones for hours to achieve the perfect flavor.",
                cookName: "Sister Pim",
                isVerified: true,
                submissionStatus: .approved
            ),
            Vendor(
                id: UUID(),
                name: "Auntie Dang's Moo Ping",
                description: "Marinated pork skewers grilled over charcoal. Tender, flavorful, and served with sticky rice. A perfect on-the-go meal.",
                location: Vendor.Location(latitude: 13.7490, longitude: 100.5030, address: "Chatuchak Market, Bangkok"),
                cuisineType: "Grilled Food",
                photos: [],
                menu: [
                    MenuItem(id: UUID(), name: "Moo Ping (5 sticks)", description: "Grilled pork skewers", price: 50, currency: "THB", category: "Grilled"),
                    MenuItem(id: UUID(), name: "Sticky Rice", description: "Steamed sticky rice", price: 10, currency: "THB", category: "Side"),
                    MenuItem(id: UUID(), name: "Sai Oua", description: "Northern Thai sausage", price: 40, currency: "THB", category: "Grilled")
                ],
                schedule: createWeeklySchedule(openTime: "07:00", closeTime: "17:00"),
                rating: 4.6,
                reviewCount: 445,
                cookStory: "Auntie Dang's marinade includes palm sugar, fish sauce, and secret spices. She grills each skewer to perfection over hot charcoal.",
                cookName: "Auntie Dang",
                isVerified: true,
                submissionStatus: .approved
            ),
            Vendor(
                id: UUID(),
                name: "Uncle Chai's Pad Krapow",
                description: "Spicy basil stir-fry served over rice with a fried egg. Choose your protein: pork, chicken, or seafood.",
                location: Vendor.Location(latitude: 13.7510, longitude: 100.4980, address: "Silom Road, Bangkok"),
                cuisineType: "Rice Dishes",
                photos: [],
                menu: [
                    MenuItem(id: UUID(), name: "Pad Krapow Moo", description: "Basil stir-fry with pork", price: 55, currency: "THB", category: "Rice"),
                    MenuItem(id: UUID(), name: "Pad Krapow Gai", description: "Basil stir-fry with chicken", price: 55, currency: "THB", category: "Rice"),
                    MenuItem(id: UUID(), name: "Pad Krapow Goong", description: "Basil stir-fry with shrimp", price: 75, currency: "THB", category: "Rice")
                ],
                schedule: createWeeklySchedule(openTime: "11:00", closeTime: "21:00"),
                rating: 4.7,
                reviewCount: 623,
                cookStory: "Uncle Chai makes his pad krapow with fresh holy basil from his own garden. The wok hei (breath of the wok) gives it that authentic street food flavor.",
                cookName: "Uncle Chai",
                isVerified: true,
                submissionStatus: .approved
            ),
            Vendor(
                id: UUID(),
                name: "Grandma Aree's Kanom Bueang",
                description: "Crispy crepes filled with sweet or savory toppings. A traditional Thai snack that's both beautiful and delicious.",
                location: Vendor.Location(latitude: 13.7460, longitude: 100.5020, address: "Wat Pho Area, Bangkok"),
                cuisineType: "Thai Dessert",
                photos: [],
                menu: [
                    MenuItem(id: UUID(), name: "Kanom Bueang (Sweet)", description: "Crispy crepe with sweet filling", price: 20, currency: "THB", category: "Dessert"),
                    MenuItem(id: UUID(), name: "Kanom Bueang (Salty)", description: "Crispy crepe with savory filling", price: 25, currency: "THB", category: "Snack"),
                    MenuItem(id: UUID(), name: "Mixed Set", description: "Mix of sweet and savory", price: 80, currency: "THB", category: "Set")
                ],
                schedule: createWeeklySchedule(openTime: "09:00", closeTime: "18:00"),
                rating: 4.5,
                reviewCount: 234,
                cookStory: "Grandma Aree learned to make kanom bueang from her mother 50 years ago. She still uses the same traditional recipe and cooking technique.",
                cookName: "Grandma Aree",
                isVerified: true,
                submissionStatus: .approved
            ),
            Vendor(
                id: UUID(),
                name: "Sister Nok's Fried Rice",
                description: "Wok-fried rice with your choice of protein. Perfectly seasoned and served with cucumber, lime, and chili sauce.",
                location: Vendor.Location(latitude: 13.7550, longitude: 100.5000, address: "MBK Center Food Court, Bangkok"),
                cuisineType: "Rice Dishes",
                photos: [],
                menu: [
                    MenuItem(id: UUID(), name: "Khao Pad (Chicken)", description: "Fried rice with chicken", price: 50, currency: "THB", category: "Rice"),
                    MenuItem(id: UUID(), name: "Khao Pad (Pork)", description: "Fried rice with pork", price: 50, currency: "THB", category: "Rice"),
                    MenuItem(id: UUID(), name: "Khao Pad (Seafood)", description: "Fried rice with seafood", price: 70, currency: "THB", category: "Rice")
                ],
                schedule: createWeeklySchedule(openTime: "10:00", closeTime: "22:00"),
                rating: 4.4,
                reviewCount: 389,
                cookStory: "Sister Nok's fried rice is known for its perfect texture - each grain is separate and flavorful. She uses day-old rice and cooks over high heat for that smoky flavor.",
                cookName: "Sister Nok",
                isVerified: true,
                submissionStatus: .approved
            ),
            Vendor(
                id: UUID(),
                name: "Uncle Yut's Massaman Curry",
                description: "Rich, aromatic Massaman curry with tender beef or chicken. A fusion of Thai and Indian flavors that's simply unforgettable.",
                location: Vendor.Location(latitude: 13.7475, longitude: 100.5015, address: "Thonglor Area, Bangkok"),
                cuisineType: "Curry",
                photos: [],
                menu: [
                    MenuItem(id: UUID(), name: "Massaman Curry (Beef)", description: "Massaman curry with beef", price: 120, currency: "THB", category: "Curry"),
                    MenuItem(id: UUID(), name: "Massaman Curry (Chicken)", description: "Massaman curry with chicken", price: 100, currency: "THB", category: "Curry"),
                    MenuItem(id: UUID(), name: "Steamed Rice", description: "Steamed jasmine rice", price: 15, currency: "THB", category: "Side")
                ],
                schedule: createWeeklySchedule(openTime: "11:00", closeTime: "20:00"),
                rating: 4.8,
                reviewCount: 278,
                cookStory: "Uncle Yut's Massaman curry recipe includes over 20 spices. He slow-cooks the meat until it's fall-off-the-bone tender.",
                cookName: "Uncle Yut",
                isVerified: true,
                submissionStatus: .approved
            ),
            Vendor(
                id: UUID(),
                name: "Auntie Sunee's Khao Soi",
                description: "Northern Thai curry noodle soup with crispy and soft noodles. Rich coconut curry broth with tender chicken or beef.",
                location: Vendor.Location(latitude: 13.7545, longitude: 100.4965, address: "Ari Area, Bangkok"),
                cuisineType: "Northern Thai",
                photos: [],
                menu: [
                    MenuItem(id: UUID(), name: "Khao Soi (Chicken)", description: "Curry noodles with chicken", price: 85, currency: "THB", category: "Noodles"),
                    MenuItem(id: UUID(), name: "Khao Soi (Beef)", description: "Curry noodles with beef", price: 95, currency: "THB", category: "Noodles"),
                    MenuItem(id: UUID(), name: "Khao Soi (Vegetarian)", description: "Curry noodles vegetarian", price: 75, currency: "THB", category: "Noodles")
                ],
                schedule: createWeeklySchedule(openTime: "11:00", closeTime: "21:00"),
                rating: 4.7,
                reviewCount: 412,
                cookStory: "Auntie Sunee is originally from Chiang Mai. She brings authentic northern flavors to Bangkok with her family's khao soi recipe.",
                cookName: "Auntie Sunee",
                isVerified: true,
                submissionStatus: .approved
            )
        ]
        
        // Sample reviews
        reviews = [
            Review(
                vendorId: vendors[0].id,
                userId: "user1",
                userName: "Foodie Explorer",
                rating: 5,
                comment: "Best pad thai I've ever had! Auntie Nok is so friendly and the food is incredible.",
                date: Date().addingTimeInterval(-86400 * 2)
            ),
            Review(
                vendorId: vendors[0].id,
                userId: "user2",
                userName: "Local Food Lover",
                rating: 4,
                comment: "Authentic flavors and great value. The pad see ew is also amazing!",
                date: Date().addingTimeInterval(-86400 * 5)
            ),
            Review(
                vendorId: vendors[1].id,
                userId: "user3",
                userName: "Dessert Enthusiast",
                rating: 5,
                comment: "Uncle Somchai's mango sticky rice is absolutely divine. The mangoes are perfectly sweet!",
                date: Date().addingTimeInterval(-86400 * 3)
            )
        ]
    }
    
    private func createWeeklySchedule(openTime: String, closeTime: String) -> [ScheduleItem] {
        return ScheduleItem.DayOfWeek.allCases.map { day in
            ScheduleItem(id: UUID(), dayOfWeek: day, openTime: openTime, closeTime: closeTime, isClosed: false)
        }
    }
    
    func addSubmission(_ submission: VendorSubmission) {
        submissions.append(submission)
    }
    
    func getVendorsNearby(location: CLLocation, radius: Double = 5000) -> [Vendor] {
        vendors.filter { vendor in
            let vendorLocation = CLLocation(latitude: vendor.location.latitude, longitude: vendor.location.longitude)
            return location.distance(from: vendorLocation) <= radius && vendor.submissionStatus == .approved
        }
        .sorted { vendor1, vendor2 in
            let loc1 = CLLocation(latitude: vendor1.location.latitude, longitude: vendor1.location.longitude)
            let loc2 = CLLocation(latitude: vendor2.location.latitude, longitude: vendor2.location.longitude)
            return location.distance(from: loc1) < location.distance(from: loc2)
        }
    }
    
    func getReviews(for vendorId: UUID) -> [Review] {
        reviews.filter { $0.vendorId == vendorId }
            .sorted { $0.date > $1.date }
    }
    
    func getStories(for vendorId: UUID) -> [Story] {
        stories.filter { $0.vendorId == vendorId }
            .sorted { $0.date > $1.date }
    }
    
    func addReview(_ review: Review) {
        reviews.append(review)
        if let index = vendors.firstIndex(where: { $0.id == review.vendorId }) {
            let vendorReviews = getReviews(for: review.vendorId)
            let averageRating = vendorReviews.map { Double($0.rating) }.reduce(0, +) / Double(vendorReviews.count)
            vendors[index].rating = averageRating
            vendors[index].reviewCount = vendorReviews.count
        }
    }
}
