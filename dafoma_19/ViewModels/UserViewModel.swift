//
//  UserViewModel.swift
//  TigerBlazers
//
//  Created by Вячеслав on 8/7/25.
//

import Foundation
import Combine
import SwiftUI

@MainActor
class UserViewModel: ObservableObject {
    @Published var currentUser: User?
    @Published var users: [User] = []
    @Published var isLoading = false
    @Published var errorMessage: String?
    @Published var isAuthenticated = false
    @Published var buddyRequests: [User] = []
    @Published var searchText = ""
    
    private var cancellables = Set<AnyCancellable>()
    
    init() {
        loadSampleUser()
    }
    
    // MARK: - Computed Properties
    var filteredUsers: [User] {
        if searchText.isEmpty {
            return users
        }
        return users.filter { user in
            user.username.localizedCaseInsensitiveContains(searchText) ||
            user.fullName.localizedCaseInsensitiveContains(searchText) ||
            (user.location?.localizedCaseInsensitiveContains(searchText) ?? false)
        }
    }
    
    var buddies: [User] {
        currentUser?.friends ?? []
    }
    
    var potentialBuddies: [User] {
        guard let currentUser = currentUser else { return [] }
        return filteredUsers.filter { user in
            user.id != currentUser.id &&
            !currentUser.friends.contains(where: { $0.id == user.id })
        }
    }
    
    // MARK: - Authentication
    func signIn(username: String, password: String) async {
        isLoading = true
        
        // Simulate authentication delay
        try? await Task.sleep(nanoseconds: 1_000_000_000)
        
        // TODO: Implement real authentication
        isAuthenticated = true
        isLoading = false
    }
    
    func signUp(user: User, password: String) async {
        isLoading = true
        
        // Simulate sign up delay
        try? await Task.sleep(nanoseconds: 1_000_000_000)
        
        // TODO: Implement real user creation
        currentUser = user
        isAuthenticated = true
        isLoading = false
    }
    
    func signOut() {
        currentUser = nil
        isAuthenticated = false
        users = []
        buddyRequests = []
    }
    
    // MARK: - User Management
    func updateUser(_ user: User) {
        currentUser = user
        
        // Update in users array if present
        if let index = users.firstIndex(where: { $0.id == user.id }) {
            users[index] = user
        }
    }
    
    func updateProfile(firstName: String, lastName: String, username: String, bio: String, experienceLevel: String, profileVisibility: ProfileVisibility) {
        guard var user = currentUser else { return }
        
        withAnimation {
            user.firstName = firstName
            user.lastName = lastName
            user.username = username
            user.bio = bio
            user.experienceLevel = experienceLevel
            user.profileVisibility = profileVisibility
            
            updateUser(user)
        }
    }
    
    func deleteAccount() async {
        isLoading = true
        
        // TODO: Implement account deletion
        try? await Task.sleep(nanoseconds: 1_000_000_000)
        
        signOut()
        isLoading = false
    }
    
    // MARK: - Buddy System
    func sendBuddyRequest(to user: User) {
        guard let currentUser = currentUser,
              !buddyRequests.contains(where: { $0.id == user.id }),
              !currentUser.friends.contains(where: { $0.id == user.id }) else { return }
        
        // TODO: Implement real buddy request sending
        // For now, simulate immediate acceptance
        addBuddy(user)
    }
    
    func acceptBuddyRequest(from user: User) {
        addBuddy(user)
        buddyRequests.removeAll { $0.id == user.id }
    }
    
    func declineBuddyRequest(from user: User) {
        buddyRequests.removeAll { $0.id == user.id }
    }
    
    private func addBuddy(_ user: User) {
        guard var currentUser = currentUser else { return }
        
        withAnimation {
            currentUser.friends.append(user)
            self.currentUser = currentUser
        }
    }
    
    func removeBuddy(_ user: User) {
        guard var currentUser = currentUser else { return }
        
        withAnimation {
            currentUser.friends.removeAll { $0.id == user.id }
            self.currentUser = currentUser
        }
    }
    
    // MARK: - Search and Discovery
    func searchUsers(query: String) {
        searchText = query
    }
    
    func clearSearch() {
        searchText = ""
    }
    
    func findUsersByActivity(_ activityType: ActivityType) -> [User] {
        return users.filter { user in
            user.preferredActivities.contains(activityType)
        }
    }
    
    func findUsersByLocation(_ location: String) -> [User] {
        return users.filter { user in
            user.location?.localizedCaseInsensitiveContains(location) ?? false
        }
    }
    
    func findUsersByFitnessLevel(_ fitnessLevel: FitnessLevel) -> [User] {
        return users.filter { $0.fitnessLevel == fitnessLevel }
    }
    
    // MARK: - Badges and Achievements
    func awardBadge(_ badge: Badge, to user: User) {
        guard let index = users.firstIndex(where: { $0.id == user.id }) else { return }
        
        withAnimation {
            users[index].badges.append(badge)
            
            if user.id == currentUser?.id {
                currentUser?.badges.append(badge)
            }
        }
    }
    
    func checkForNewBadges(for user: User) {
        // TODO: Implement badge checking logic based on user activities and achievements
        let tripCount = user.completedTrips.count
        
        // Example: Award badge for completing first trip
        if tripCount == 1 && !user.badges.contains(where: { $0.title == "First Adventure" }) {
            let firstAdventureBadge = Badge(
                title: "First Adventure",
                description: "Completed your first trip!",
                iconName: "mountain.2.fill",
                category: .trips
            )
            awardBadge(firstAdventureBadge, to: user)
        }
        
        // Example: Award badge for multiple trips
        if tripCount >= 5 && !user.badges.contains(where: { $0.title == "Explorer" }) {
            let explorerBadge = Badge(
                title: "Explorer",
                description: "Completed 5 adventures!",
                iconName: "map.fill",
                category: .trips
            )
            awardBadge(explorerBadge, to: user)
        }
    }
    
    // MARK: - Statistics
    func getUserStatistics(for user: User) -> UserStatistics {
        return UserStatistics(
            totalTrips: user.completedTrips.count,
            totalBadges: user.badges.count,
            totalFriends: user.friends.count,
            memberSince: user.joinedDate,
            favoriteActivity: getMostFrequentActivity(for: user)
        )
    }
    
    private func getMostFrequentActivity(for user: User) -> ActivityType? {
        let activities = user.completedTrips.flatMap { $0.activities }
        let activityCounts = Dictionary(grouping: activities, by: { $0.type })
            .mapValues { $0.count }
        
        return activityCounts.max(by: { $0.value < $1.value })?.key
    }
    
    // MARK: - Data Persistence
    func saveUserData() {
        // TODO: Implement CoreData or CloudKit persistence
        isLoading = true
        
        DispatchQueue.main.asyncAfter(deadline: .now() + 1) {
            self.isLoading = false
        }
    }
    
    func loadUsers() {
        // TODO: Implement CoreData or CloudKit loading
        isLoading = true
        
        DispatchQueue.main.asyncAfter(deadline: .now() + 1) {
            self.isLoading = false
        }
    }
    
    // MARK: - Private Methods
    private func loadSampleUser() {
        currentUser = User.sampleUser
        isAuthenticated = true
        users = [User.sampleUser]
    }
    
    // MARK: - Error Handling
    private func handleError(_ error: Error) {
        errorMessage = error.localizedDescription
    }
    
    func clearError() {
        errorMessage = nil
    }
}

// MARK: - User Statistics
struct UserStatistics {
    let totalTrips: Int
    let totalBadges: Int
    let totalFriends: Int
    let memberSince: Date
    let favoriteActivity: ActivityType?
}