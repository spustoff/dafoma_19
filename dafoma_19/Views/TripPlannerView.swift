//
//  TripPlannerView.swift
//  TigerBlazers
//
//  Created by Вячеслав on 8/7/25.
//

import SwiftUI
import MapKit

struct TripPlannerView: View {
    @StateObject private var viewModel = TripViewModel()
    @State private var showingCreateTrip = false
    @State private var selectedTrip: Trip?
    @State private var showingTripDetails = false
    
    var body: some View {
        NavigationView {
            VStack(spacing: 0) {
                // Header
                headerView
                
                // Content
                if viewModel.trips.isEmpty {
                    emptyStateView
                } else {
                    tripListView
                }
            }
            .background(Color.backgroundPrimary)
            .navigationBarHidden(true)
        }
        .sheet(isPresented: $showingCreateTrip) {
            CreateTripView(tripViewModel: viewModel)
        }
        .sheet(item: $selectedTrip) { trip in
            TripDetailView(trip: trip, viewModel: viewModel)
        }
    }
    
    private var headerView: some View {
        VStack(spacing: 16) {
            HStack {
                Text(Strings.TripPlanner.title)
                    .font(.system(size: 32, weight: .bold, design: .rounded))
                    .foregroundColor(.textPrimary)
                
                Spacer()
                
                Button {
                    showingCreateTrip = true
                } label: {
                    Image(systemName: "plus.circle.fill")
                        .font(.system(size: 28))
                        .foregroundColor(.tigerRed)
                }
            }
            
            // Search Bar
            HStack {
                Image(systemName: "magnifyingglass")
                    .foregroundColor(.textSecondary)
                
                TextField("Search trips...", text: $viewModel.searchText)
                    .textFieldStyle(PlainTextFieldStyle())
                
                if !viewModel.searchText.isEmpty {
                    Button {
                        viewModel.clearSearch()
                    } label: {
                        Image(systemName: "xmark.circle.fill")
                            .foregroundColor(.textSecondary)
                    }
                }
            }
            .padding(.horizontal, 16)
            .padding(.vertical, 12)
            .background(Color.backgroundSecondary)
            .cornerRadius(12)
        }
        .padding(.horizontal, 20)
        .padding(.top, 16)
        .padding(.bottom, 8)
    }
    
    private var emptyStateView: some View {
        VStack(spacing: 24) {
            Spacer()
            
            Image(systemName: "map.fill")
                .font(.system(size: 80, weight: .light))
                .foregroundColor(.tigerRed.opacity(0.6))
            
            VStack(spacing: 12) {
                Text("Plan Your First Adventure")
                    .font(.system(size: 24, weight: .bold, design: .rounded))
                    .foregroundColor(.textPrimary)
                
                Text("Create custom itineraries combining travel and sports activities")
                    .font(.system(size: 16))
                    .foregroundColor(.textSecondary)
                    .multilineTextAlignment(.center)
                    .padding(.horizontal, 40)
            }
            
            Button {
                showingCreateTrip = true
            } label: {
                HStack {
                    Image(systemName: "plus")
                        .font(.system(size: 16, weight: .semibold))
                    Text("Create Trip")
                        .font(.system(size: 18, weight: .semibold))
                }
                .foregroundColor(.white)
                .frame(maxWidth: .infinity)
                .frame(height: 56)
                .background(LinearGradient.tigerGradient)
                .cornerRadius(28)
                .shadow(color: .tigerRed.opacity(0.3), radius: 8, x: 0, y: 4)
            }
            .padding(.horizontal, 40)
            
            Spacer()
        }
    }
    
    private var tripListView: some View {
        ScrollView {
            LazyVStack(spacing: 16) {
                // Upcoming Trips Section
                if !viewModel.upcomingTrips.isEmpty {
                    tripSection(
                        title: "Upcoming Adventures",
                        trips: viewModel.upcomingTrips,
                        color: .vibrantGreen
                    )
                }
                
                // Current Trips Section
                if !viewModel.currentTrips.isEmpty {
                    tripSection(
                        title: "Current Adventures",
                        trips: viewModel.currentTrips,
                        color: .goldenYellow
                    )
                }
                
                // Past Trips Section
                if !viewModel.pastTrips.isEmpty {
                    tripSection(
                        title: "Past Adventures",
                        trips: viewModel.pastTrips,
                        color: .textSecondary
                    )
                }
            }
            .padding(.horizontal, 20)
            .padding(.bottom, 100)
        }
    }
    
    private func tripSection(title: String, trips: [Trip], color: Color) -> some View {
        VStack(alignment: .leading, spacing: 12) {
            HStack {
                Text(title)
                    .font(.system(size: 20, weight: .bold))
                    .foregroundColor(.textPrimary)
                
                Spacer()
                
                Circle()
                    .fill(color)
                    .frame(width: 8, height: 8)
            }
            
            ForEach(trips) { trip in
                TripCardView(trip: trip) {
                    selectedTrip = trip
                }
            }
        }
    }
}

struct TripCardView: View {
    let trip: Trip
    let onTap: () -> Void
    
    var body: some View {
        Button(action: onTap) {
            VStack(alignment: .leading, spacing: 16) {
                // Header
                HStack {
                    VStack(alignment: .leading, spacing: 4) {
                        Text(trip.title)
                            .font(.system(size: 18, weight: .bold))
                            .foregroundColor(.textPrimary)
                            .lineLimit(1)
                        
                        Text(trip.destination)
                            .font(.system(size: 14, weight: .medium))
                            .foregroundColor(.textSecondary)
                    }
                    
                    Spacer()
                    
                    VStack(alignment: .trailing, spacing: 4) {
                        Text("\(trip.duration) days")
                            .font(.system(size: 12, weight: .medium))
                            .foregroundColor(.tigerRed)
                        
                        if trip.isCompleted {
                            Image(systemName: "checkmark.circle.fill")
                                .foregroundColor(.vibrantGreen)
                        }
                    }
                }
                
                // Progress Bar
                if !trip.activities.isEmpty {
                    VStack(alignment: .leading, spacing: 8) {
                        HStack {
                            Text("Activities")
                                .font(.system(size: 12, weight: .medium))
                                .foregroundColor(.textSecondary)
                            
                            Spacer()
                            
                            Text("\(trip.completedActivitiesCount)/\(trip.activitiesCount)")
                                .font(.system(size: 12, weight: .medium))
                                .foregroundColor(.textSecondary)
                        }
                        
                        ProgressView(value: trip.progress)
                            .progressViewStyle(LinearProgressViewStyle(tint: .tigerRed))
                            .scaleEffect(y: 0.8)
                    }
                }
                
                // Date and Activities Summary
                HStack {
                    HStack(spacing: 4) {
                        Image(systemName: "calendar")
                            .font(.system(size: 12))
                            .foregroundColor(.textSecondary)
                        
                        Text(trip.startDate, style: .date)
                            .font(.system(size: 12, weight: .medium))
                            .foregroundColor(.textSecondary)
                    }
                    
                    Spacer()
                    
                    HStack(spacing: 4) {
                        Image(systemName: "figure.hiking")
                            .font(.system(size: 12))
                            .foregroundColor(.textSecondary)
                        
                        Text("\(trip.activitiesCount) activities")
                            .font(.system(size: 12, weight: .medium))
                            .foregroundColor(.textSecondary)
                    }
                }
            }
            .padding(20)
            .background(Color.cardBackground)
            .cornerRadius(16)
            .shadow(color: .black.opacity(0.05), radius: 8, x: 0, y: 2)
            .overlay(
                RoundedRectangle(cornerRadius: 16)
                    .stroke(Color.divider.opacity(0.5), lineWidth: 0.5)
            )
        }
        .buttonStyle(PlainButtonStyle())
    }
}

// Placeholder views for Create and Detail

struct TripDetailView: View {
    let trip: Trip
    @ObservedObject var viewModel: TripViewModel
    @Environment(\.dismiss) private var dismiss
    
    var body: some View {
        NavigationView {
            ScrollView {
                VStack(alignment: .leading, spacing: 20) {
                    Text(trip.title)
                        .font(.title)
                        .fontWeight(.bold)
                    
                    Text(trip.destination)
                        .font(.title2)
                        .foregroundColor(.secondary)
                    
                    Text(trip.description)
                        .font(.body)
                    
                    // TODO: Add map, activities list, etc.
                    
                    Spacer(minLength: 100)
                }
                .padding()
            }
            .navigationTitle("Trip Details")
            .navigationBarTitleDisplayMode(.inline)
            .navigationBarHidden(false)
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button("Close") {
                        dismiss()
                    }
                }
            }
        }
    }
}

#Preview {
    TripPlannerView()
}