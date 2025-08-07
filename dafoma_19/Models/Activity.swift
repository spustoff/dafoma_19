//
//  Activity.swift
//  TigerBlazers
//
//  Created by Вячеслав on 8/7/25.
//

import Foundation
import CoreLocation
import SwiftUI

enum ActivityType: String, CaseIterable {
    case hiking = "hiking"
    case cycling = "cycling"
    case skiing = "skiing"
    case snowboarding = "snowboarding"
    case climbing = "climbing"
    case surfing = "surfing"
    case kayaking = "kayaking"
    case running = "running"
    case swimming = "swimming"
    case yoga = "yoga"
    case other = "other"
    
    var icon: String {
        switch self {
        case .hiking: return "figure.hiking"
        case .cycling: return "bicycle"
        case .skiing: return "figure.skiing.downhill"
        case .snowboarding: return "figure.snowboarding"
        case .climbing: return "figure.climbing"
        case .surfing: return "figure.surfing"
        case .kayaking: return "figure.kayaking"
        case .running: return "figure.run"
        case .swimming: return "figure.swimming"
        case .yoga: return "figure.yoga"
        case .other: return "figure.mixed.cardio"
        }
    }
    
    var displayName: String {
        switch self {
        case .hiking: return "Hiking"
        case .cycling: return "Cycling"
        case .skiing: return "Skiing"
        case .snowboarding: return "Snowboarding"
        case .climbing: return "Rock Climbing"
        case .surfing: return "Surfing"
        case .kayaking: return "Kayaking"
        case .running: return "Running"
        case .swimming: return "Swimming"
        case .yoga: return "Yoga"
        case .other: return "Other"
        }
    }
}

enum DifficultyLevel: String, CaseIterable {
    case easy = "easy"
    case moderate = "moderate"  
    case hard = "hard"
    case extreme = "extreme"
    
    var displayName: String {
        switch self {
        case .easy: return "Легко"
        case .moderate: return "Умеренно"
        case .hard: return "Сложно"
        case .extreme: return "Экстрим"
        }
    }
}

struct Activity: Identifiable {
    let id = UUID()
    var title: String
    var type: ActivityType
    var description: String
    var location: String
    var coordinates: CLLocationCoordinate2D?
    var scheduledDate: Date
    var duration: TimeInterval // in seconds
    var difficulty: DifficultyLevel
    var maxParticipants: Int?
    var currentParticipants: [User] = []
    var isCompleted: Bool = false
    var notes: String = ""
    var photos: [String] = [] // URL strings for photos
    var rating: Double? // 1.0 to 5.0
    var cost: Double?
    var equipmentNeeded: [String] = []
    var weatherDependent: Bool = false
    
    // Computed properties
    var availableSpots: Int {
        guard let maxParticipants = maxParticipants else { return Int.max }
        return max(0, maxParticipants - currentParticipants.count)
    }
    
    var isFull: Bool {
        guard let maxParticipants = maxParticipants else { return false }
        return currentParticipants.count >= maxParticipants
    }
    
    var formattedDuration: String {
        let hours = Int(duration) / 3600
        let minutes = (Int(duration) % 3600) / 60
        
        if hours > 0 {
            return minutes > 0 ? "\(hours)h \(minutes)m" : "\(hours)h"
        } else {
            return "\(minutes)m"
        }
    }
    
    init(title: String, type: ActivityType, description: String, location: String, scheduledDate: Date, duration: TimeInterval, difficulty: DifficultyLevel) {
        self.title = title
        self.type = type
        self.description = description
        self.location = location
        self.scheduledDate = scheduledDate
        self.duration = duration
        self.difficulty = difficulty
    }
    
    // Convenience initializer for CreateActivityView
    init(title: String, description: String, type: ActivityType, location: String, date: Date, duration: Int, difficulty: DifficultyLevel, cost: Double, maxParticipants: Int, meetingPoint: String, equipment: String, requirements: String, isPublic: Bool) {
        self.title = title
        self.type = type
        self.description = description
        self.location = location
        self.scheduledDate = date
        self.duration = TimeInterval(duration * 60) // Convert minutes to seconds
        self.difficulty = difficulty
        self.maxParticipants = maxParticipants
        self.cost = cost
        self.notes = """
        Место встречи: \(meetingPoint)
        
        Необходимое снаряжение: \(equipment)
        
        Требования: \(requirements)
        """
        self.equipmentNeeded = equipment.components(separatedBy: ",").map { $0.trimmingCharacters(in: .whitespacesAndNewlines) }.filter { !$0.isEmpty }
    }
}

extension Activity {
    static let sampleActivities = [
        Activity(
            title: "Morning Trail Run",
            type: .running,
            description: "Scenic trail run through the forest with beautiful views",
            location: "Griffith Park, Los Angeles",
            scheduledDate: Date().addingTimeInterval(86400),
            duration: 3600, // 1 hour
            difficulty: .moderate
        ),
        Activity(
            title: "Beach Yoga Session",
            type: .yoga,
            description: "Relaxing yoga session on the beach at sunrise",
            location: "Santa Monica Beach",
            scheduledDate: Date().addingTimeInterval(86400 * 2),
            duration: 4500, // 1.25 hours
            difficulty: .easy
        ),
        Activity(
            title: "Mountain Bike Adventure",
            type: .cycling,
            description: "Challenging mountain bike trail with technical sections",
            location: "Malibu Creek State Park",
            scheduledDate: Date().addingTimeInterval(86400 * 3),
            duration: 7200, // 2 hours
            difficulty: .hard
        )
    ]
}

extension DifficultyLevel {
    var icon: String {
        switch self {
        case .easy: return "leaf.fill"
        case .moderate: return "figure.walk"
        case .hard: return "mountain.2.fill"
        case .extreme: return "flame.fill"
        }
    }
    
    var color: Color {
        switch self {
        case .easy: return .green
        case .moderate: return .yellow
        case .hard: return .orange
        case .extreme: return .red
        }
    }
}

