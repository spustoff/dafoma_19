//
//  ActivitiesFeedView.swift
//  TigerBlazers
//
//  Created by Вячеслав on 8/7/25.
//

import SwiftUI

struct ActivitiesFeedView: View {
    @StateObject private var viewModel = ActivityViewModel()
    @State private var selectedFilter: ActivityFilter = .all
    @State private var showingCreateActivity = false
    @State private var selectedActivity: Activity?
    
    enum ActivityFilter: String, CaseIterable {
        case all = "All"
        case nearby = "Nearby"
        case today = "Today"
        case upcoming = "Upcoming"
        
        var icon: String {
            switch self {
            case .all: return "list.bullet"
            case .nearby: return "location"
            case .today: return "calendar"
            case .upcoming: return "clock"
            }
        }
    }
    
    var body: some View {
        NavigationView {
            VStack(spacing: 0) {
                // Header
                headerView
                
                // Filter Tabs
                filterTabsView
                
                // Content
                if filteredActivities.isEmpty {
                    emptyStateView
                } else {
                    activitiesListView
                }
            }
            .background(Color.backgroundPrimary)
            .navigationBarHidden(true)
        }
        .sheet(isPresented: $showingCreateActivity) {
            CreateActivityView(activityViewModel: viewModel)
        }
        .sheet(item: $selectedActivity) { activity in
            ActivityDetailView(activity: activity, viewModel: viewModel)
        }
    }
    
    private var headerView: some View {
        VStack(spacing: 16) {
            HStack {
                Text(Strings.Activities.title)
                    .font(.system(size: 32, weight: .bold, design: .rounded))
                    .foregroundColor(.textPrimary)
                
                Spacer()
                
                Button {
                    showingCreateActivity = true
                } label: {
                    Image(systemName: "plus.circle.fill")
                        .font(.system(size: 28))
                        .foregroundColor(.vibrantGreen)
                }
            }
            
            // Search Bar
            HStack {
                Image(systemName: "magnifyingglass")
                    .foregroundColor(.textSecondary)
                
                TextField("Search activities...", text: $viewModel.searchText)
                    .textFieldStyle(PlainTextFieldStyle())
                
                if !viewModel.searchText.isEmpty {
                    Button {
                        viewModel.clearFilters()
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
    
    private var filterTabsView: some View {
        ScrollView(.horizontal, showsIndicators: false) {
            HStack(spacing: 12) {
                ForEach(ActivityFilter.allCases, id: \.self) { filter in
                    Button {
                        withAnimation(.easeInOut(duration: 0.3)) {
                            selectedFilter = filter
                        }
                    } label: {
                        HStack(spacing: 8) {
                            Image(systemName: filter.icon)
                                .font(.system(size: 14, weight: .medium))
                            
                            Text(filter.rawValue)
                                .font(.system(size: 14, weight: .medium))
                        }
                        .foregroundColor(selectedFilter == filter ? .white : .textSecondary)
                        .padding(.horizontal, 16)
                        .padding(.vertical, 10)
                        .background(
                            selectedFilter == filter ?
                            LinearGradient.adventureGradient :
                            LinearGradient(gradient: Gradient(colors: [Color.backgroundSecondary]), startPoint: .leading, endPoint: .trailing)
                        )
                        .cornerRadius(20)
                        .overlay(
                            RoundedRectangle(cornerRadius: 20)
                                .stroke(selectedFilter == filter ? Color.clear : Color.divider.opacity(0.5), lineWidth: 1)
                        )
                    }
                    .buttonStyle(PlainButtonStyle())
                }
            }
            .padding(.horizontal, 20)
        }
        .padding(.bottom, 16)
    }
    
    private var filteredActivities: [Activity] {
        switch selectedFilter {
        case .all:
            return viewModel.filteredActivities
        case .nearby:
            return viewModel.nearbyActivities
        case .today:
            return viewModel.todayActivities
        case .upcoming:
            return viewModel.upcomingActivities
        }
    }
    
    private var emptyStateView: some View {
        VStack(spacing: 24) {
            Spacer()
            
            Image(systemName: selectedFilter.icon)
                .font(.system(size: 80, weight: .light))
                .foregroundColor(.vibrantGreen.opacity(0.6))
            
            VStack(spacing: 12) {
                Text("No \(selectedFilter.rawValue) Activities")
                    .font(.system(size: 24, weight: .bold, design: .rounded))
                    .foregroundColor(.textPrimary)
                
                Text("Discover amazing sports activities or create your own")
                    .font(.system(size: 16))
                    .foregroundColor(.textSecondary)
                    .multilineTextAlignment(.center)
                    .padding(.horizontal, 40)
            }
            
            Button {
                showingCreateActivity = true
            } label: {
                HStack {
                    Image(systemName: "plus")
                        .font(.system(size: 16, weight: .semibold))
                    Text("Create Activity")
                        .font(.system(size: 18, weight: .semibold))
                }
                .foregroundColor(.white)
                .frame(maxWidth: .infinity)
                .frame(height: 56)
                .background(LinearGradient.adventureGradient)
                .cornerRadius(28)
                .shadow(color: .vibrantGreen.opacity(0.3), radius: 8, x: 0, y: 4)
            }
            .padding(.horizontal, 40)
            
            Spacer()
        }
    }
    
    private var activitiesListView: some View {
        ScrollView {
            LazyVStack(spacing: 16) {
                ForEach(filteredActivities) { activity in
                    ActivityCardView(activity: activity) {
                        selectedActivity = activity
                    }
                }
            }
            .padding(.horizontal, 20)
            .padding(.bottom, 100)
        }
    }
}

struct ActivityCardView: View {
    let activity: Activity
    let onTap: () -> Void
    
    var body: some View {
        Button(action: onTap) {
            VStack(alignment: .leading, spacing: 16) {
                // Header
                HStack {
                    // Activity Type Icon
                    ZStack {
                        Circle()
                            .fill(activityColor.opacity(0.2))
                            .frame(width: 48, height: 48)
                        
                        Image(systemName: activity.type.icon)
                            .font(.system(size: 20, weight: .semibold))
                            .foregroundColor(activityColor)
                    }
                    
                    VStack(alignment: .leading, spacing: 4) {
                        Text(activity.title)
                            .font(.system(size: 18, weight: .bold))
                            .foregroundColor(.textPrimary)
                            .lineLimit(1)
                        
                        Text(activity.location)
                            .font(.system(size: 14, weight: .medium))
                            .foregroundColor(.textSecondary)
                            .lineLimit(1)
                    }
                    
                    Spacer()
                    
                    VStack(alignment: .trailing, spacing: 4) {
                        DifficultyBadge(difficulty: activity.difficulty)
                        
                        if activity.isCompleted {
                            Image(systemName: "checkmark.circle.fill")
                                .foregroundColor(.vibrantGreen)
                                .font(.system(size: 16))
                        }
                    }
                }
                
                // Description
                Text(activity.description)
                    .font(.system(size: 14))
                    .foregroundColor(.textSecondary)
                    .lineLimit(2)
                
                // Details Row
                HStack {
                    // Date
                    HStack(spacing: 4) {
                        Image(systemName: "calendar")
                            .font(.system(size: 12))
                            .foregroundColor(.textSecondary)
                        
                        Text(activity.scheduledDate, style: .date)
                            .font(.system(size: 12, weight: .medium))
                            .foregroundColor(.textSecondary)
                    }
                    
                    Spacer()
                    
                    // Duration
                    HStack(spacing: 4) {
                        Image(systemName: "clock")
                            .font(.system(size: 12))
                            .foregroundColor(.textSecondary)
                        
                        Text(activity.formattedDuration)
                            .font(.system(size: 12, weight: .medium))
                            .foregroundColor(.textSecondary)
                    }
                    
                    Spacer()
                    
                    // Participants
                    HStack(spacing: 4) {
                        Image(systemName: "person.2")
                            .font(.system(size: 12))
                            .foregroundColor(.textSecondary)
                        
                        if let maxParticipants = activity.maxParticipants {
                            Text("\(activity.currentParticipants.count)/\(maxParticipants)")
                                .font(.system(size: 12, weight: .medium))
                                .foregroundColor(.textSecondary)
                        } else {
                            Text("\(activity.currentParticipants.count)")
                                .font(.system(size: 12, weight: .medium))
                                .foregroundColor(.textSecondary)
                        }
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
    
    private var activityColor: Color {
        switch activity.type {
        case .hiking: return .hikingGreen
        case .cycling: return .cyclingBlue
        case .skiing, .snowboarding: return .skiingWhite
        case .surfing, .kayaking, .swimming: return .waterBlue
        case .climbing: return .climbingOrange
        default: return .tigerRed
        }
    }
}

struct DifficultyBadge: View {
    let difficulty: DifficultyLevel
    
    var body: some View {
        Text(difficulty.displayName)
            .font(.system(size: 10, weight: .bold))
            .foregroundColor(.white)
            .padding(.horizontal, 8)
            .padding(.vertical, 4)
            .background(difficultyColor)
            .cornerRadius(8)
    }
    
    private var difficultyColor: Color {
        switch difficulty {
        case .easy: return .green
        case .moderate: return .yellow
        case .hard: return .orange
        case .extreme: return .red
        }
    }
}

// Placeholder views

struct ActivityDetailView: View {
    let activity: Activity
    @ObservedObject var viewModel: ActivityViewModel
    @Environment(\.dismiss) private var dismiss
    
    var body: some View {
        NavigationView {
            ScrollView {
                VStack(alignment: .leading, spacing: 20) {
                    Text(activity.title)
                        .font(.title)
                        .fontWeight(.bold)
                    
                    // TODO: Add full activity details
                    
                    Spacer(minLength: 100)
                }
                .padding()
            }
            .navigationTitle("Activity Details")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button("Close") { dismiss() }
                }
            }
        }
    }
}

#Preview {
    ActivitiesFeedView()
}