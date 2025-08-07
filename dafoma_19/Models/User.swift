//
//  User.swift
//  TigerBlazers
//
//  Created by Вячеслав on 8/7/25.
//

import Foundation

enum FitnessLevel: String, CaseIterable {
    case sedentary = "sedentary"
    case lightlyActive = "lightly_active"
    case moderatelyActive = "moderately_active"
    case veryActive = "very_active"
    case extremelyActive = "extremely_active"
    
    var displayName: String {
        switch self {
        case .sedentary: return "Sedentary"
        case .lightlyActive: return "Lightly Active"
        case .moderatelyActive: return "Moderately Active"
        case .veryActive: return "Very Active"
        case .extremelyActive: return "Extremely Active"
        }
    }
}

struct User: Identifiable {
    let id = UUID()
    var username: String
    var email: String
    var firstName: String
    var lastName: String
    var profileImageURL: String?
    var bio: String?
    var location: String?
    var dateOfBirth: Date?
    var fitnessLevel: FitnessLevel
    var experienceLevel: String = "Beginner"
    var preferredActivities: [ActivityType] = []
    var completedTrips: [Trip] = []
    var badges: [Badge] = []
    var friends: [User] = []
    var joinedDate: Date
    var isVerified: Bool = false
    
    // Privacy settings
    var profileVisibility: ProfileVisibility = .publicProfile
    var allowDirectMessages: Bool = true
    var shareLocation: Bool = false
    
    // Computed properties
    var fullName: String {
        "\(firstName) \(lastName)"
    }
    
    var age: Int? {
        guard let dateOfBirth = dateOfBirth else { return nil }
        return Calendar.current.dateComponents([.year], from: dateOfBirth, to: Date()).year
    }
    

    
    init(username: String, email: String, firstName: String, lastName: String, fitnessLevel: FitnessLevel) {
        self.username = username
        self.email = email
        self.firstName = firstName
        self.lastName = lastName
        self.fitnessLevel = fitnessLevel
        self.joinedDate = Date()
    }
}

enum ProfileVisibility: String, CaseIterable {
    case publicProfile = "public"
    case friendsOnly = "friends_only"
    case privateProfile = "private"
    
    var displayName: String {
        switch self {
        case .publicProfile: return "Public"
        case .friendsOnly: return "Friends Only"
        case .privateProfile: return "Private"
        }
    }
}

struct Badge: Identifiable {
    let id = UUID()
    var title: String
    var description: String
    var iconName: String
    var earnedDate: Date
    var category: BadgeCategory
    
    init(title: String, description: String, iconName: String, category: BadgeCategory) {
        self.title = title
        self.description = description
        self.iconName = iconName
        self.category = category
        self.earnedDate = Date()
    }
}

enum BadgeCategory: String, CaseIterable {
    case distance = "distance"
    case trips = "trips"
    case social = "social"
    case achievement = "achievement"
    case seasonal = "seasonal"
    
    var displayName: String {
        rawValue.capitalized
    }
}

extension User {
    static let sampleUser = User(
        username: "adventurer123",
        email: "user@example.com",
        firstName: "Alex",
        lastName: "Johnson",
        fitnessLevel: .moderatelyActive
    )
}