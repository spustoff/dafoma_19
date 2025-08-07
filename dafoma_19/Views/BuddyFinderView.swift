//
//  BuddyFinderView.swift
//  TigerBlazers
//
//  Created by Вячеслав on 8/7/25.
//

import SwiftUI

struct BuddyFinderView: View {
    @StateObject private var userViewModel = UserViewModel()
    @State private var selectedTab: BuddyTab = .discover
    @State private var showingProfile: User?
    
    enum BuddyTab: String, CaseIterable {
        case discover = "Discover"
        case buddies = "My Buddies"
        case requests = "Requests"
        
        var icon: String {
            switch self {
            case .discover: return "person.2"
            case .buddies: return "heart.fill"
            case .requests: return "bell"
            }
        }
    }
    
    var body: some View {
        NavigationView {
            VStack(spacing: 0) {
                // Header
                headerView
                
                // Tab Navigation
                tabNavigationView
                
                // Content
                Group {
                    switch selectedTab {
                    case .discover:
                        discoverView
                    case .buddies:
                        buddiesView
                    case .requests:
                        requestsView
                    }
                }
            }
            .background(Color.backgroundPrimary)
            .navigationBarHidden(true)
        }
        .sheet(item: $showingProfile) { user in
            UserProfileView(user: user, userViewModel: userViewModel)
        }
    }
    
    private var headerView: some View {
        VStack(spacing: 16) {
            HStack {
                Text(Strings.BuddyFinder.title)
                    .font(.system(size: 32, weight: .bold, design: .rounded))
                    .foregroundColor(.textPrimary)
                
                Spacer()
                
                // Notification badge for requests
                ZStack {
                    Image(systemName: "bell")
                        .font(.system(size: 24))
                        .foregroundColor(.textSecondary)
                    
                    if !userViewModel.buddyRequests.isEmpty {
                        Circle()
                            .fill(Color.alertRed)
                            .frame(width: 8, height: 8)
                            .offset(x: 8, y: -8)
                    }
                }
            }
            
            // Search Bar
            HStack {
                Image(systemName: "magnifyingglass")
                    .foregroundColor(.textSecondary)
                
                TextField("Search adventurers...", text: $userViewModel.searchText)
                    .textFieldStyle(PlainTextFieldStyle())
                
                if !userViewModel.searchText.isEmpty {
                    Button {
                        userViewModel.clearSearch()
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
    
    private var tabNavigationView: some View {
        HStack(spacing: 0) {
            ForEach(BuddyTab.allCases, id: \.self) { tab in
                Button {
                    withAnimation(.easeInOut(duration: 0.3)) {
                        selectedTab = tab
                    }
                } label: {
                    VStack(spacing: 8) {
                        HStack(spacing: 6) {
                            Image(systemName: tab.icon)
                                .font(.system(size: 16, weight: .medium))
                            
                            Text(tab.rawValue)
                                .font(.system(size: 16, weight: .medium))
                            
                            if tab == .requests && !userViewModel.buddyRequests.isEmpty {
                                Text("\(userViewModel.buddyRequests.count)")
                                    .font(.system(size: 12, weight: .bold))
                                    .foregroundColor(.white)
                                    .frame(width: 20, height: 20)
                                    .background(Color.alertRed)
                                    .cornerRadius(10)
                            }
                        }
                        .foregroundColor(selectedTab == tab ? .tigerRed : .textSecondary)
                        
                        Rectangle()
                            .fill(selectedTab == tab ? Color.tigerRed : Color.clear)
                            .frame(height: 2)
                    }
                }
                .frame(maxWidth: .infinity)
            }
        }
        .padding(.horizontal, 20)
        .padding(.bottom, 16)
    }
    
    private var discoverView: some View {
        ScrollView {
            LazyVStack(spacing: 16) {
                if userViewModel.potentialBuddies.isEmpty {
                    VStack(spacing: 24) {
                        Spacer(minLength: 100)
                        
                        Image(systemName: "person.2")
                            .font(.system(size: 80, weight: .light))
                            .foregroundColor(.tigerRed.opacity(0.6))
                        
                        VStack(spacing: 12) {
                            Text("No Adventurers Found")
                                .font(.system(size: 24, weight: .bold, design: .rounded))
                                .foregroundColor(.textPrimary)
                            
                            Text("Try adjusting your search or check back later")
                                .font(.system(size: 16))
                                .foregroundColor(.textSecondary)
                                .multilineTextAlignment(.center)
                        }
                        
                        Spacer()
                    }
                } else {
                    ForEach(userViewModel.potentialBuddies) { user in
                        BuddyCardView(user: user, userViewModel: userViewModel) {
                            showingProfile = user
                        }
                    }
                }
            }
            .padding(.horizontal, 20)
            .padding(.bottom, 100)
        }
    }
    
    private var buddiesView: some View {
        ScrollView {
            LazyVStack(spacing: 16) {
                if userViewModel.buddies.isEmpty {
                    VStack(spacing: 24) {
                        Spacer(minLength: 100)
                        
                        Image(systemName: "heart")
                            .font(.system(size: 80, weight: .light))
                            .foregroundColor(.tigerRed.opacity(0.6))
                        
                        VStack(spacing: 12) {
                            Text("No Adventure Buddies Yet")
                                .font(.system(size: 24, weight: .bold, design: .rounded))
                                .foregroundColor(.textPrimary)
                            
                            Text("Connect with fellow adventurers to start planning trips together")
                                .font(.system(size: 16))
                                .foregroundColor(.textSecondary)
                                .multilineTextAlignment(.center)
                                .padding(.horizontal, 40)
                        }
                        
                        Spacer()
                    }
                } else {
                    ForEach(userViewModel.buddies) { buddy in
                        BuddyCardView(user: buddy, userViewModel: userViewModel, isBuddy: true) {
                            showingProfile = buddy
                        }
                    }
                }
            }
            .padding(.horizontal, 20)
            .padding(.bottom, 100)
        }
    }
    
    private var requestsView: some View {
        ScrollView {
            LazyVStack(spacing: 16) {
                if userViewModel.buddyRequests.isEmpty {
                    VStack(spacing: 24) {
                        Spacer(minLength: 100)
                        
                        Image(systemName: "bell.slash")
                            .font(.system(size: 80, weight: .light))
                            .foregroundColor(.textSecondary.opacity(0.6))
                        
                        VStack(spacing: 12) {
                            Text("No Buddy Requests")
                                .font(.system(size: 24, weight: .bold, design: .rounded))
                                .foregroundColor(.textPrimary)
                            
                            Text("When someone wants to be your adventure buddy, you'll see their request here")
                                .font(.system(size: 16))
                                .foregroundColor(.textSecondary)
                                .multilineTextAlignment(.center)
                                .padding(.horizontal, 40)
                        }
                        
                        Spacer()
                    }
                } else {
                    ForEach(userViewModel.buddyRequests) { user in
                        BuddyRequestCardView(user: user, userViewModel: userViewModel)
                    }
                }
            }
            .padding(.horizontal, 20)
            .padding(.bottom, 100)
        }
    }
}

struct BuddyCardView: View {
    let user: User
    @ObservedObject var userViewModel: UserViewModel
    var isBuddy: Bool = false
    let onTap: () -> Void
    
    var body: some View {
        Button(action: onTap) {
            VStack(alignment: .leading, spacing: 16) {
                HStack {
                    // Profile Image Placeholder
                    ZStack {
                        Circle()
                            .fill(LinearGradient.tigerGradient)
                            .frame(width: 60, height: 60)
                        
                        Text(user.firstName.prefix(1) + user.lastName.prefix(1))
                            .font(.system(size: 20, weight: .bold))
                            .foregroundColor(.white)
                    }
                    
                    VStack(alignment: .leading, spacing: 4) {
                        Text(user.fullName)
                            .font(.system(size: 18, weight: .bold))
                            .foregroundColor(.textPrimary)
                        
                        Text("@\(user.username)")
                            .font(.system(size: 14, weight: .medium))
                            .foregroundColor(.textSecondary)
                        
                        if let location = user.location {
                            Text(location)
                                .font(.system(size: 12))
                                .foregroundColor(.textSecondary)
                        }
                    }
                    
                    Spacer()
                    
                    VStack(alignment: .trailing, spacing: 4) {
                        Text(user.experienceLevel)
                            .font(.system(size: 12, weight: .bold))
                            .foregroundColor(.tigerRed)
                            .padding(.horizontal, 8)
                            .padding(.vertical, 4)
                            .background(Color.tigerRed.opacity(0.1))
                            .cornerRadius(8)
                        
                        Text("\(user.completedTrips.count) trips")
                            .font(.system(size: 12))
                            .foregroundColor(.textSecondary)
                    }
                }
                
                if let bio = user.bio, !bio.isEmpty {
                    Text(bio)
                        .font(.system(size: 14))
                        .foregroundColor(.textSecondary)
                        .lineLimit(2)
                }
                
                // Preferred Activities
                if !user.preferredActivities.isEmpty {
                    ScrollView(.horizontal, showsIndicators: false) {
                        HStack(spacing: 8) {
                            ForEach(Array(user.preferredActivities.prefix(3)), id: \.self) { activity in
                                HStack(spacing: 4) {
                                    Image(systemName: activity.icon)
                                        .font(.system(size: 10))
                                    
                                    Text(activity.displayName)
                                        .font(.system(size: 10, weight: .medium))
                                }
                                .foregroundColor(.vibrantGreen)
                                .padding(.horizontal, 8)
                                .padding(.vertical, 4)
                                .background(Color.vibrantGreen.opacity(0.1))
                                .cornerRadius(8)
                            }
                        }
                    }
                }
                
                // Action Buttons
                HStack(spacing: 12) {
                    if isBuddy {
                        Button {
                            // TODO: Start chat
                        } label: {
                            HStack {
                                Image(systemName: "message.fill")
                                    .font(.system(size: 14))
                                Text("Chat")
                                    .font(.system(size: 14, weight: .semibold))
                            }
                            .foregroundColor(.white)
                            .frame(maxWidth: .infinity)
                            .frame(height: 36)
                            .background(Color.vibrantGreen)
                            .cornerRadius(18)
                        }
                        
                        Button {
                            userViewModel.removeBuddy(user)
                        } label: {
                            Text("Remove")
                                .font(.system(size: 14, weight: .semibold))
                                .foregroundColor(.alertRed)
                                .frame(maxWidth: .infinity)
                                .frame(height: 36)
                                .background(Color.alertRed.opacity(0.1))
                                .cornerRadius(18)
                        }
                    } else {
                        Button {
                            userViewModel.sendBuddyRequest(to: user)
                        } label: {
                            HStack {
                                Image(systemName: "person.badge.plus")
                                    .font(.system(size: 14))
                                Text("Add Buddy")
                                    .font(.system(size: 14, weight: .semibold))
                            }
                            .foregroundColor(.white)
                            .frame(maxWidth: .infinity)
                            .frame(height: 36)
                            .background(LinearGradient.tigerGradient)
                            .cornerRadius(18)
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
}

struct BuddyRequestCardView: View {
    let user: User
    @ObservedObject var userViewModel: UserViewModel
    
    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            HStack {
                // Profile Image Placeholder
                ZStack {
                    Circle()
                        .fill(LinearGradient.adventureGradient)
                        .frame(width: 50, height: 50)
                    
                    Text(user.firstName.prefix(1) + user.lastName.prefix(1))
                        .font(.system(size: 16, weight: .bold))
                        .foregroundColor(.white)
                }
                
                VStack(alignment: .leading, spacing: 4) {
                    Text(user.fullName)
                        .font(.system(size: 16, weight: .bold))
                        .foregroundColor(.textPrimary)
                    
                    Text("wants to be your adventure buddy")
                        .font(.system(size: 14))
                        .foregroundColor(.textSecondary)
                }
                
                Spacer()
            }
            
            HStack(spacing: 12) {
                Button {
                    userViewModel.acceptBuddyRequest(from: user)
                } label: {
                    Text("Accept")
                        .font(.system(size: 14, weight: .semibold))
                        .foregroundColor(.white)
                        .frame(maxWidth: .infinity)
                        .frame(height: 36)
                        .background(Color.vibrantGreen)
                        .cornerRadius(18)
                }
                
                Button {
                    userViewModel.declineBuddyRequest(from: user)
                } label: {
                    Text("Decline")
                        .font(.system(size: 14, weight: .semibold))
                        .foregroundColor(.textSecondary)
                        .frame(maxWidth: .infinity)
                        .frame(height: 36)
                        .background(Color.backgroundSecondary)
                        .cornerRadius(18)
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
}

// Placeholder for User Profile View
struct UserProfileView: View {
    let user: User
    @ObservedObject var userViewModel: UserViewModel
    @Environment(\.dismiss) private var dismiss
    
    var body: some View {
        NavigationView {
            ScrollView {
                VStack(spacing: 20) {
                    Text(user.fullName)
                        .font(.title)
                        .fontWeight(.bold)
                    
                    // TODO: Add full user profile details
                    
                    Spacer(minLength: 100)
                }
                .padding()
            }
            .navigationTitle("Profile")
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
    BuddyFinderView()
}