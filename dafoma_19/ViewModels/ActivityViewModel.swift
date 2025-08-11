//
//  ActivityViewModel.swift
//  TigerBlazers
//
//  Created by Вячеслав on 8/7/25.
//

import Foundation
import Combine
import CoreLocation
import SwiftUI

@MainActor
class ActivityViewModel: ObservableObject {
    @Published var activities: [Activity] = []
    @Published var isLoading = false
    @Published var errorMessage: String?
    @Published var searchText = ""
    @Published var selectedActivityType: ActivityType?
    @Published var selectedDifficulty: DifficultyLevel?
    @Published var userLocation: CLLocationCoordinate2D?
    @Published var searchRadius: Double = 50.0 // km
    
    private var cancellables = Set<AnyCancellable>()
    
    init() {
        loadSampleData()
    }
    
    // MARK: - Computed Properties
    var filteredActivities: [Activity] {
        var filtered = activities
        
        // Filter by search text
        if !searchText.isEmpty {
            filtered = filtered.filter { activity in
                activity.title.localizedCaseInsensitiveContains(searchText) ||
                activity.location.localizedCaseInsensitiveContains(searchText) ||
                activity.description.localizedCaseInsensitiveContains(searchText)
            }
        }
        
        // Filter by activity type
        if let selectedType = selectedActivityType {
            filtered = filtered.filter { $0.type == selectedType }
        }
        
        // Filter by difficulty
        if let selectedDifficulty = selectedDifficulty {
            filtered = filtered.filter { $0.difficulty == selectedDifficulty }
        }
        
        return filtered
    }
    
    var upcomingActivities: [Activity] {
        filteredActivities.filter { $0.scheduledDate > Date() && !$0.isCompleted }
            .sorted { $0.scheduledDate < $1.scheduledDate }
    }
    
    var pastActivities: [Activity] {
        filteredActivities.filter { $0.scheduledDate < Date() || $0.isCompleted }
            .sorted { $0.scheduledDate > $1.scheduledDate }
    }
    
    var todayActivities: [Activity] {
        let calendar = Calendar.current
        let today = Date()
        return filteredActivities.filter { activity in
            calendar.isDate(activity.scheduledDate, inSameDayAs: today)
        }
    }
    
    var nearbyActivities: [Activity] {
        guard let userLocation = userLocation else { 
            // Return sample activities when location is not available
            return Array(filteredActivities.prefix(5))
        }
        
        return filteredActivities.filter { activity in
            guard let activityCoordinate = activity.coordinates else { return false }
            let distance = CLLocation(latitude: userLocation.latitude, longitude: userLocation.longitude)
                .distance(from: CLLocation(latitude: activityCoordinate.latitude, longitude: activityCoordinate.longitude))
            return distance <= searchRadius * 1000 // Convert km to meters
        }.sorted { activity1, activity2 in
            guard let coord1 = activity1.coordinates, let coord2 = activity2.coordinates else { return false }
            let distance1 = CLLocation(latitude: userLocation.latitude, longitude: userLocation.longitude)
                .distance(from: CLLocation(latitude: coord1.latitude, longitude: coord1.longitude))
            let distance2 = CLLocation(latitude: userLocation.latitude, longitude: userLocation.longitude)
                .distance(from: CLLocation(latitude: coord2.latitude, longitude: coord2.longitude))
            return distance1 < distance2
        }
    }
    
    // MARK: - Activity Management
    func addActivity(_ activity: Activity) {
        withAnimation {
            activities.append(activity)
        }
    }
    
    func updateActivity(_ activity: Activity) {
        guard let index = activities.firstIndex(where: { $0.id == activity.id }) else { return }
        withAnimation {
            activities[index] = activity
        }
    }
    
    func deleteActivity(_ activity: Activity) {
        withAnimation {
            activities.removeAll { $0.id == activity.id }
        }
    }
    
    func joinActivity(_ activity: Activity, user: User) {
        guard let index = activities.firstIndex(where: { $0.id == activity.id }),
              !activities[index].currentParticipants.contains(where: { $0.id == user.id }),
              !activities[index].isFull else { return }
        
        withAnimation {
            activities[index].currentParticipants.append(user)
        }
    }
    
    func leaveActivity(_ activity: Activity, user: User) {
        guard let index = activities.firstIndex(where: { $0.id == activity.id }) else { return }
        
        withAnimation {
            activities[index].currentParticipants.removeAll { $0.id == user.id }
        }
    }
    
    func completeActivity(_ activity: Activity) {
        guard let index = activities.firstIndex(where: { $0.id == activity.id }) else { return }
        withAnimation {
            activities[index].isCompleted = true
        }
    }
    
    func rateActivity(_ activity: Activity, rating: Double) {
        guard let index = activities.firstIndex(where: { $0.id == activity.id }) else { return }
        withAnimation {
            activities[index].rating = rating
        }
    }
    
    // MARK: - Search and Filtering
    func searchActivities(query: String) {
        searchText = query
    }
    
    func filterByType(_ type: ActivityType?) {
        selectedActivityType = type
    }
    
    func filterByDifficulty(_ difficulty: DifficultyLevel?) {
        selectedDifficulty = difficulty
    }
    
    func clearFilters() {
        searchText = ""
        selectedActivityType = nil
        selectedDifficulty = nil
    }
    
    func updateSearchRadius(_ radius: Double) {
        searchRadius = radius
    }
    
    // MARK: - Location Services
    func updateUserLocation(_ location: CLLocationCoordinate2D) {
        userLocation = location
    }
    
    func getDistanceToActivity(_ activity: Activity) -> Double? {
        guard let userLocation = userLocation,
              let activityCoordinate = activity.coordinates else { return nil }
        
        let distance = CLLocation(latitude: userLocation.latitude, longitude: userLocation.longitude)
            .distance(from: CLLocation(latitude: activityCoordinate.latitude, longitude: activityCoordinate.longitude))
        
        return distance / 1000 // Convert to kilometers
    }
    
    // MARK: - Recommendations
    func getRecommendedActivities(for user: User) -> [Activity] {
        let userPreferences = user.preferredActivities
        let userFitnessLevel = user.fitnessLevel
        
        var recommended = activities.filter { activity in
            // Filter by user's preferred activities
            userPreferences.contains(activity.type) &&
            // Filter by appropriate difficulty based on fitness level
            isDifficultyAppropriate(activity.difficulty, for: userFitnessLevel) &&
            // Only upcoming activities
            activity.scheduledDate > Date() &&
            !activity.isCompleted
        }
        
        // Sort by date and limit to top 10
        recommended.sort { $0.scheduledDate < $1.scheduledDate }
        return Array(recommended.prefix(10))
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
    
    // MARK: - Data Persistence
    func saveActivities() {
        // TODO: Implement CoreData or CloudKit persistence
        isLoading = true
        
        DispatchQueue.main.asyncAfter(deadline: .now() + 1) {
            self.isLoading = false
        }
    }
    
    func loadActivities() {
        // TODO: Implement CoreData or CloudKit loading
        isLoading = true
        
        DispatchQueue.main.asyncAfter(deadline: .now() + 1) {
            self.isLoading = false
        }
    }
    
    // MARK: - Private Methods
    private func loadSampleData() {
        activities = Activity.sampleActivities
    }
    
    // MARK: - Error Handling
    private func handleError(_ error: Error) {
        errorMessage = error.localizedDescription
    }
    
    func clearError() {
        errorMessage = nil
    }
}