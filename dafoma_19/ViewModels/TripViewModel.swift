//
//  TripViewModel.swift
//  TigerBlazers
//
//  Created by Вячеслав on 8/7/25.
//

import Foundation
import Combine
import CoreLocation
import SwiftUI

@MainActor
class TripViewModel: ObservableObject {
    @Published var trips: [Trip] = []
    @Published var isLoading = false
    @Published var errorMessage: String?
    @Published var searchText = ""
    @Published var selectedTrip: Trip?
    
    private var cancellables = Set<AnyCancellable>()
    
    init() {
        loadSampleData()
    }
    
    // MARK: - Computed Properties
    var filteredTrips: [Trip] {
        if searchText.isEmpty {
            return trips
        }
        return trips.filter { trip in
            trip.title.localizedCaseInsensitiveContains(searchText) ||
            trip.destination.localizedCaseInsensitiveContains(searchText)
        }
    }
    
    var upcomingTrips: [Trip] {
        filteredTrips.filter { $0.startDate > Date() && !$0.isCompleted }
            .sorted { $0.startDate < $1.startDate }
    }
    
    var pastTrips: [Trip] {
        filteredTrips.filter { $0.endDate < Date() || $0.isCompleted }
            .sorted { $0.startDate > $1.startDate }
    }
    
    var currentTrips: [Trip] {
        let now = Date()
        return filteredTrips.filter { trip in
            trip.startDate <= now && trip.endDate >= now && !trip.isCompleted
        }
    }
    
    // MARK: - Trip Management
    func addTrip(_ trip: Trip) {
        withAnimation {
            trips.append(trip)
        }
    }
    
    func updateTrip(_ trip: Trip) {
        guard let index = trips.firstIndex(where: { $0.id == trip.id }) else { return }
        withAnimation {
            trips[index] = trip
        }
    }
    
    func deleteTrip(_ trip: Trip) {
        withAnimation {
            trips.removeAll { $0.id == trip.id }
        }
    }
    
    func deleteTrip(at indexSet: IndexSet) {
        withAnimation {
            trips.remove(atOffsets: indexSet)
        }
    }
    
    func completeTrip(_ trip: Trip) {
        guard let index = trips.firstIndex(where: { $0.id == trip.id }) else { return }
        withAnimation {
            trips[index].isCompleted = true
        }
    }
    
    // MARK: - Activity Management within Trips
    func addActivityToTrip(activity: Activity, tripId: UUID) {
        guard let tripIndex = trips.firstIndex(where: { $0.id == tripId }) else { return }
        withAnimation {
            trips[tripIndex].activities.append(activity)
        }
    }
    
    func updateActivityInTrip(activity: Activity, tripId: UUID) {
        guard let tripIndex = trips.firstIndex(where: { $0.id == tripId }),
              let activityIndex = trips[tripIndex].activities.firstIndex(where: { $0.id == activity.id }) else { return }
        withAnimation {
            trips[tripIndex].activities[activityIndex] = activity
        }
    }
    
    func removeActivityFromTrip(activityId: UUID, tripId: UUID) {
        guard let tripIndex = trips.firstIndex(where: { $0.id == tripId }) else { return }
        withAnimation {
            trips[tripIndex].activities.removeAll { $0.id == activityId }
        }
    }
    
    // MARK: - Data Persistence
    func saveTrips() {
        // TODO: Implement CoreData or CloudKit persistence
        isLoading = true
        
        DispatchQueue.main.asyncAfter(deadline: .now() + 1) {
            self.isLoading = false
            // Simulate successful save
        }
    }
    
    func loadTrips() {
        // TODO: Implement CoreData or CloudKit loading
        isLoading = true
        
        DispatchQueue.main.asyncAfter(deadline: .now() + 1) {
            self.isLoading = false
            // Load saved trips
        }
    }
    
    // MARK: - Search and Filtering
    func searchTrips(query: String) {
        searchText = query
    }
    
    func clearSearch() {
        searchText = ""
    }
    
    // MARK: - Trip Recommendations
    func getRecommendedTrips(for user: User) -> [Trip] {
        // TODO: Implement AI-powered trip recommendations based on user preferences
        return Array(trips.prefix(3))
    }
    
    // MARK: - Private Methods
    private func loadSampleData() {
        trips = Trip.sampleTrips
    }
    
    // MARK: - Error Handling
    private func handleError(_ error: Error) {
        errorMessage = error.localizedDescription
    }
    
    func clearError() {
        errorMessage = nil
    }
}