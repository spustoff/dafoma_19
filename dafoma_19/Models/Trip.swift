//
//  Trip.swift
//  TigerBlazers
//
//  Created by Вячеслав on 8/7/25.
//

import Foundation
import CoreLocation

struct Trip: Identifiable {
    let id = UUID()
    var title: String
    var destination: String
    var startDate: Date
    var endDate: Date
    var description: String
    var activities: [Activity]
    var coordinates: CLLocationCoordinate2D?
    var budget: Double?
    var isCompleted: Bool = false
    var photos: [String] = [] // URL strings for photos
    var notes: String = ""
    var companions: [User] = []
    
    // Computed properties
    var duration: Int {
        Calendar.current.dateComponents([.day], from: startDate, to: endDate).day ?? 0
    }
    
    var activitiesCount: Int {
        activities.count
    }
    
    var completedActivitiesCount: Int {
        activities.filter { $0.isCompleted }.count
    }
    
    var progress: Double {
        guard activitiesCount > 0 else { return 0 }
        return Double(completedActivitiesCount) / Double(activitiesCount)
    }
    
    init(title: String, destination: String, startDate: Date, endDate: Date, description: String = "") {
        self.title = title
        self.destination = destination
        self.startDate = startDate
        self.endDate = endDate
        self.description = description
        self.activities = []
    }
    
    // Convenience initializer for CreateTripView  
    init(title: String, description: String, destination: String, startDate: Date, endDate: Date, difficulty: DifficultyLevel, activities: [ActivityType], estimatedCost: Double, maxParticipants: Int, isPublic: Bool, notes: String) {
        self.title = title
        self.destination = destination
        self.startDate = startDate
        self.endDate = endDate
        self.description = description
        self.activities = []
        self.budget = estimatedCost
        self.notes = notes
        // Дополнительные поля можно добавить позже по мере развития модели
    }
}

extension Trip {
    static let sampleTrips = [
        Trip(
            title: "Alpine Adventure",
            destination: "Swiss Alps",
            startDate: Date().addingTimeInterval(86400 * 7),
            endDate: Date().addingTimeInterval(86400 * 14),
            description: "Skiing and snowboarding in the beautiful Swiss Alps"
        ),
        Trip(
            title: "Coastal Cycling",
            destination: "Big Sur, California",
            startDate: Date().addingTimeInterval(86400 * 30),
            endDate: Date().addingTimeInterval(86400 * 35),
            description: "Scenic cycling along the Pacific Coast Highway"
        )
    ]
}