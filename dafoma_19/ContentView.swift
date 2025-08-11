//
//  ContentView.swift
//  TigerBlazers
//
//  Created by Вячеслав on 8/7/25.
//

import SwiftUI

struct ContentView: View {
    @State private var selectedTab = 0
    @StateObject private var locationService = LocationService()
    @State private var showLocationPermission = false
    
    var body: some View {
        TabView(selection: $selectedTab) {
            TripPlannerView()
                .tabItem {
                    Image(systemName: selectedTab == 0 ? "map.fill" : "map")
                    Text(Strings.Navigation.planner)
                }
                .tag(0)
            
            ActivitiesFeedView()
                .tabItem {
                    Image(systemName: selectedTab == 1 ? "figure.hiking" : "figure.walk")
                    Text(Strings.Navigation.activities)
                }
                .tag(1)
            
            JournalView()
                .tabItem {
                    Image(systemName: selectedTab == 2 ? "book.fill" : "book")
                    Text(Strings.Navigation.journal)
                }
                .tag(2)
            
            BuddyFinderView()
                .tabItem {
                    Image(systemName: selectedTab == 3 ? "person.2.fill" : "person.2")
                    Text(Strings.Navigation.buddies)
                }
                .tag(3)
            
            ProfileView()
                .tabItem {
                    Image(systemName: selectedTab == 4 ? "person.crop.circle.fill" : "person.crop.circle")
                    Text(Strings.Navigation.profile)
                }
                .tag(4)
        }
        .accentColor(.tigerRed)
        .environmentObject(locationService)
        .onAppear {
            setupTabBarAppearance()
            
            // Check if we should show location permission prompt
            DispatchQueue.main.asyncAfter(deadline: .now() + 1.0) {
                if locationService.shouldShowLocationPrompt {
                    showLocationPermission = true
                }
            }
        }
        .sheet(isPresented: $showLocationPermission) {
            LocationPermissionView(
                locationService: locationService,
                isPresented: $showLocationPermission
            )
        }
    }
    
    private func setupTabBarAppearance() {
        let appearance = UITabBarAppearance()
        appearance.configureWithOpaqueBackground()
        appearance.backgroundColor = UIColor.systemBackground
        
        // Selected item color
        appearance.selectionIndicatorTintColor = UIColor(Color.tigerRed)
        
        // Normal state
        appearance.stackedLayoutAppearance.normal.iconColor = UIColor.secondaryLabel
        appearance.stackedLayoutAppearance.normal.titleTextAttributes = [
            .foregroundColor: UIColor.secondaryLabel
        ]
        
        // Selected state
        appearance.stackedLayoutAppearance.selected.iconColor = UIColor(Color.tigerRed)
        appearance.stackedLayoutAppearance.selected.titleTextAttributes = [
            .foregroundColor: UIColor(Color.tigerRed)
        ]
        
        UITabBar.appearance().standardAppearance = appearance
        UITabBar.appearance().scrollEdgeAppearance = appearance
    }
}

struct ProfileView: View {
    @StateObject private var userViewModel = UserViewModel()
    @State private var showingEditProfile = false
    @State private var showingSettings = false
    
    var body: some View {
        NavigationView {
            ScrollView {
                VStack(spacing: 24) {
                    // Profile Header
                    VStack(spacing: 16) {
                        // Profile Image
                        ZStack {
                            Circle()
                                .fill(LinearGradient.tigerGradient)
                                .frame(width: 120, height: 120)
                            
                            if let user = userViewModel.currentUser {
                                Text(user.firstName.prefix(1) + user.lastName.prefix(1))
                                    .font(.system(size: 40, weight: .bold))
                                    .foregroundColor(.white)
                            }
                        }
                        
                        // User Info
                        if let user = userViewModel.currentUser {
                            VStack(spacing: 8) {
                                Text(user.fullName)
                                    .font(.system(size: 24, weight: .bold))
                                    .foregroundColor(.textPrimary)
                                
                                Text("@\(user.username)")
                                    .font(.system(size: 16, weight: .medium))
                                    .foregroundColor(.textSecondary)
                                
                                Text(user.experienceLevel)
                                    .font(.system(size: 14, weight: .semibold))
                                    .foregroundColor(.tigerRed)
                                    .padding(.horizontal, 12)
                                    .padding(.vertical, 6)
                                    .background(Color.tigerRed.opacity(0.1))
                                    .cornerRadius(12)
                            }
                        }
                    }
                    .padding(.top, 20)
                    
                    // Stats Section
                    if let user = userViewModel.currentUser {
                        HStack(spacing: 0) {
                            StatItemView(
                                title: "Trips",
                                value: "\(user.completedTrips.count)",
                                color: .tigerRed
                            )
                            
                            Divider()
                                .frame(height: 40)
                            
                            StatItemView(
                                title: "Badges",
                                value: "\(user.badges.count)",
                                color: .goldenYellow
                            )
                            
                            Divider()
                                .frame(height: 40)
                            
                            StatItemView(
                                title: "Buddies",
                                value: "\(user.friends.count)",
                                color: .vibrantGreen
                            )
                        }
                        .padding(.horizontal, 20)
                        .padding(.vertical, 16)
                        .background(Color.cardBackground)
                        .cornerRadius(16)
                        .shadow(color: .black.opacity(0.05), radius: 8, x: 0, y: 2)
                    }
                    
                    // Menu Items
                    VStack(spacing: 0) {
                        ProfileMenuRow(
                            icon: "person.circle",
                            title: "Edit Profile",
                            color: .tigerRed
                        ) {
                            showingEditProfile = true
                        }
                        
                        Divider()
                            .padding(.leading, 60)
                        
                        ProfileMenuRow(
                            icon: "gearshape",
                            title: "Settings",
                            color: .textSecondary
                        ) {
                            showingSettings = true
                        }
                        
                        Divider()
                            .padding(.leading, 60)
                        
                        ProfileMenuRow(
                            icon: "bell",
                            title: "Notifications",
                            color: .textSecondary
                        ) {
                            // TODO: Notifications
                        }
                    }
                    .background(Color.cardBackground)
                    .cornerRadius(16)
                    .shadow(color: .black.opacity(0.05), radius: 8, x: 0, y: 2)
                    
                    Spacer(minLength: 100)
                }
                .padding(.horizontal, 20)
            }
            .background(Color.backgroundPrimary)
            .navigationTitle("Profile")
            .navigationBarHidden(true)
            .sheet(isPresented: $showingEditProfile) {
                EditProfileView(userViewModel: userViewModel)
            }
            .sheet(isPresented: $showingSettings) {
                SettingsView(userViewModel: userViewModel)
            }
        }
    }
}

struct StatItemView: View {
    let title: String
    let value: String
    let color: Color
    
    var body: some View {
        VStack(spacing: 8) {
            Text(value)
                .font(.system(size: 24, weight: .bold))
                .foregroundColor(color)
            
            Text(title)
                .font(.system(size: 14, weight: .medium))
                .foregroundColor(.textSecondary)
        }
        .frame(maxWidth: .infinity)
    }
}

struct ProfileMenuRow: View {
    let icon: String
    let title: String
    let color: Color
    let action: () -> Void
    
    var body: some View {
        Button(action: action) {
            HStack(spacing: 16) {
                Image(systemName: icon)
                    .font(.system(size: 20))
                    .foregroundColor(color)
                    .frame(width: 24)
                
                Text(title)
                    .font(.system(size: 16, weight: .medium))
                    .foregroundColor(.textPrimary)
                
                Spacer()
                
                Image(systemName: "chevron.right")
                    .font(.system(size: 14, weight: .medium))
                    .foregroundColor(.textSecondary)
            }
            .padding(.horizontal, 20)
            .padding(.vertical, 16)
        }
        .buttonStyle(PlainButtonStyle())
    }
}

#Preview {
    ContentView()
}
