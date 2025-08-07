//
//  DataFetchService.swift
//  TigerBlazers
//
//  Created by Вячеслав on 8/7/25.
//

import Foundation
import Combine
import CoreLocation

class DataFetchService: ObservableObject {
    @Published var isLoading = false
    @Published var errorMessage: String?
    
    private let locationService = LocationService()
    private var cancellables = Set<AnyCancellable>()
    
    init() {
        setupSubscriptions()
    }
    
    private func setupSubscriptions() {
        // Monitor Location service errors
        locationService.$errorMessage
            .compactMap { $0 }
            .sink { [weak self] error in
                self?.errorMessage = error
            }
            .store(in: &cancellables)
    }
    
    // MARK: - Weather Data
    func fetchWeatherData(for coordinate: CLLocationCoordinate2D) async throws -> WeatherData {
        // TODO: Implement actual weather API integration
        // For now, return mock data
        return WeatherData(
            temperature: Double.random(in: 15...30),
            condition: WeatherCondition.allCases.randomElement() ?? .sunny,
            humidity: Double.random(in: 30...80),
            windSpeed: Double.random(in: 0...20),
            description: "Perfect for outdoor activities"
        )
    }
    
    // MARK: - Activity Recommendations
    func fetchActivityRecommendations(for user: User, nearLocation location: CLLocationCoordinate2D) async throws -> [Activity] {
        isLoading = true
        defer { isLoading = false }
        
        // Use sample activities for now (replace with your preferred data source)
        let activities = Activity.sampleActivities
        
        // Filter and score based on user preferences
        let recommendations = activities
            .filter { activity in
                // Filter by user's preferred activities
                user.preferredActivities.contains(activity.type) &&
                // Filter by appropriate difficulty
                isDifficultyAppropriate(activity.difficulty, for: user.fitnessLevel) &&
                // Only future activities
                activity.scheduledDate > Date()
            }
            .sorted { activity1, activity2 in
                // Sort by relevance score
                let score1 = calculateRelevanceScore(activity1, for: user, at: location)
                let score2 = calculateRelevanceScore(activity2, for: user, at: location)
                return score1 > score2
            }
        
        return Array(recommendations.prefix(10))
    }
    
    private func isDifficultyAppropriate(_ difficulty: DifficultyLevel, for fitnessLevel: FitnessLevel) -> Bool {
        switch fitnessLevel {
        case .sedentary, .lightlyActive:
            return difficulty == .easy || difficulty == .moderate
        case .moderatelyActive:
            return difficulty != .extreme
        case .veryActive, .extremelyActive:
            return true
        }
    }
    
    private func calculateRelevanceScore(_ activity: Activity, for user: User, at location: CLLocationCoordinate2D) -> Double {
        var score = 0.0
        
        // Preference match (highest weight)
        if user.preferredActivities.contains(activity.type) {
            score += 10.0
        }
        
        // Difficulty match
        switch (user.fitnessLevel, activity.difficulty) {
        case (.sedentary, .easy), (.lightlyActive, .easy), (.lightlyActive, .moderate):
            score += 8.0
        case (.moderatelyActive, .moderate), (.moderatelyActive, .hard):
            score += 8.0
        case (.veryActive, .hard), (.veryActive, .extreme), (.extremelyActive, .extreme):
            score += 8.0
        default:
            score += 5.0
        }
        
        // Distance factor (closer is better)
        if let activityLocation = activity.coordinates {
            let distance = locationService.distance(from: location, to: activityLocation)
            score += max(0, 10 - distance) // Decrease score with distance
        }
        
        // Time factor (sooner activities get slight preference)
        let timeUntilActivity = activity.scheduledDate.timeIntervalSinceNow
        let daysUntilActivity = timeUntilActivity / 86400 // Convert to days
        score += max(0, 5 - daysUntilActivity * 0.1) // Slight preference for nearer dates
        
        // Availability factor
        if !activity.isFull {
            score += 3.0
        }
        
        return score
    }
    
    // MARK: - Trip Planning AI
    func generateTripSuggestions(for destination: String, duration: Int, userPreferences: [ActivityType]) async throws -> [TripSuggestion] {
        isLoading = true
        defer { isLoading = false }
        
        // TODO: Implement AI-powered trip suggestion logic
        // For now, return mock suggestions
        let suggestions = [
            TripSuggestion(
                title: "Adventure Seeker's \(destination) Experience",
                description: "Perfect blend of outdoor activities and local culture",
                duration: duration,
                activities: userPreferences.prefix(3).map { type in
                    ActivitySuggestion(
                        type: type,
                        title: "\(type.displayName) Adventure",
                        estimatedDuration: 3600,
                        difficulty: .moderate
                    )
                },
                estimatedCost: Double.random(in: 500...2000)
            ),
            TripSuggestion(
                title: "Relaxed \(destination) Getaway",
                description: "A more leisurely pace with beautiful scenery",
                duration: duration,
                activities: userPreferences.prefix(2).map { type in
                    ActivitySuggestion(
                        type: type,
                        title: "Scenic \(type.displayName)",
                        estimatedDuration: 5400,
                        difficulty: .easy
                    )
                },
                estimatedCost: Double.random(in: 300...1200)
            )
        ]
        
        return suggestions
    }
    
    // MARK: - Social Features
    func findNearbyAdventurers(location: CLLocationCoordinate2D, radius: Double = 25) async throws -> [User] {
        // TODO: Implement user discovery based on location
        // For privacy, this would need explicit opt-in from users
        return []
    }
    
    // MARK: - Error Handling
    func clearError() {
        errorMessage = nil
    }
}

// MARK: - Supporting Data Models
struct WeatherData {
    let temperature: Double
    let condition: WeatherCondition
    let humidity: Double
    let windSpeed: Double
    let description: String
}

enum WeatherCondition: String, CaseIterable {
    case sunny = "sunny"
    case cloudy = "cloudy"
    case partlyCloudy = "partly_cloudy"
    case rainy = "rainy"
    case snowy = "snowy"
    case windy = "windy"
    case stormy = "stormy"
    
    var icon: String {
        switch self {
        case .sunny: return "sun.max.fill"
        case .cloudy: return "cloud.fill"
        case .partlyCloudy: return "cloud.sun.fill"
        case .rainy: return "cloud.rain.fill"
        case .snowy: return "cloud.snow.fill"
        case .windy: return "wind"
        case .stormy: return "cloud.bolt.fill"
        }
    }
}

struct TripSuggestion: Identifiable {
    let id = UUID()
    let title: String
    let description: String
    let duration: Int
    let activities: [ActivitySuggestion]
    let estimatedCost: Double
}

struct ActivitySuggestion: Identifiable {
    let id = UUID()
    let type: ActivityType
    let title: String
    let estimatedDuration: TimeInterval
    let difficulty: DifficultyLevel
}
