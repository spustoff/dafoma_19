//
//  SettingsView.swift
//  TigerBlazers
//
//  Created by Вячеслав on 8/7/25.
//

import SwiftUI

struct SettingsView: View {
    @Environment(\.presentationMode) var presentationMode
    @EnvironmentObject var themeManager: ThemeManager
    @ObservedObject var userViewModel: UserViewModel
    
    @State private var notificationsEnabled = true
    @State private var locationEnabled = true
    @State private var pushNotifications = true
    @State private var emailNotifications = true
    @State private var activityUpdates = true
    @State private var buddyRequests = true
    @State private var tripReminders = true
    
    var body: some View {
        NavigationView {
            ScrollView {
                VStack(spacing: 24) {
                    // Notifications Section
                    SettingsSection(title: "Notifications") {
                        VStack(spacing: 16) {
                            SettingsToggleRow(
                                icon: "bell.fill",
                                title: "Push Notifications",
                                subtitle: "Receive notifications on your device",
                                isOn: $pushNotifications,
                                color: .tigerRed
                            )
                            
                            SettingsToggleRow(
                                icon: "envelope.fill",
                                title: "Email Notifications",
                                subtitle: "Receive updates via email",
                                isOn: $emailNotifications,
                                color: .goldenYellow
                            )
                            
                            SettingsToggleRow(
                                icon: "figure.run",
                                title: "Activity Updates",
                                subtitle: "Get notified about new activities",
                                isOn: $activityUpdates,
                                color: .vibrantGreen
                            )
                            
                            SettingsToggleRow(
                                icon: "person.2.fill",
                                title: "Buddy Requests",
                                subtitle: "Notifications for new buddy requests",
                                isOn: $buddyRequests,
                                color: .tigerRed
                            )
                            
                            SettingsToggleRow(
                                icon: "calendar",
                                title: "Trip Reminders",
                                subtitle: "Reminders for upcoming trips",
                                isOn: $tripReminders,
                                color: .goldenYellow
                            )
                        }
                    }
                    
                    // Privacy & Security Section
                    SettingsSection(title: "Privacy & Security") {
                        VStack(spacing: 16) {
                            SettingsToggleRow(
                                icon: "location.fill",
                                title: "Location Services",
                                subtitle: "Allow app to access your location",
                                isOn: $locationEnabled,
                                color: .vibrantGreen
                            )
                            
                            SettingsActionRow(
                                icon: "lock.fill",
                                title: "Privacy Settings",
                                subtitle: "Manage who can see your profile",
                                color: .textSecondary
                            ) {
                                // TODO: Navigate to privacy settings
                            }
                            
                            SettingsActionRow(
                                icon: "shield.fill",
                                title: "Blocked Users",
                                subtitle: "Manage blocked users",
                                color: .alertRed
                            ) {
                                // TODO: Navigate to blocked users
                            }
                        }
                    }
                    
                    // App Preferences Section
                    SettingsSection(title: "App Preferences") {
                        VStack(spacing: 16) {
                            SettingsToggleRow(
                                icon: "moon.fill",
                                title: "Dark Mode",
                                subtitle: "Use dark appearance",
                                isOn: $themeManager.isDarkMode,
                                color: .textSecondary
                            )
                            
                            SettingsActionRow(
                                icon: "globe",
                                title: "Language",
                                subtitle: "English",
                                color: .textSecondary
                            ) {
                                // TODO: Language selection
                            }
                            
                            SettingsActionRow(
                                icon: "arrow.clockwise",
                                title: "Clear Cache",
                                subtitle: "Free up storage space",
                                color: .goldenYellow
                            ) {
                                clearCache()
                            }
                        }
                    }
                    
                    // About Section
                    SettingsSection(title: "About") {
                        VStack(spacing: 16) {
                            SettingsActionRow(
                                icon: "info.circle.fill",
                                title: "App Version",
                                subtitle: "1.0.0",
                                color: .textSecondary
                            ) {
                                // No action needed
                            }
                            
                            SettingsActionRow(
                                icon: "doc.text.fill",
                                title: "Terms of Service",
                                subtitle: "View terms and conditions",
                                color: .textSecondary
                            ) {
                                // TODO: Open terms of service
                            }
                            
                            SettingsActionRow(
                                icon: "hand.raised.fill",
                                title: "Privacy Policy",
                                subtitle: "View privacy policy",
                                color: .textSecondary
                            ) {
                                // TODO: Open privacy policy
                            }
                        }
                    }
                    
                    Spacer(minLength: 100)
                }
                .padding(.horizontal, 20)
            }
            .background(Color.backgroundPrimary)
            .navigationTitle("Settings")
            .navigationBarTitleDisplayMode(.large)
            .navigationBarBackButtonHidden(true)
            .toolbar {
                ToolbarItem(placement: .navigationBarLeading) {
                    Button("Done") {
                        presentationMode.wrappedValue.dismiss()
                    }
                    .foregroundColor(.tigerRed)
                    .font(.system(size: 16, weight: .semibold))
                }
            }
        }
    }
    
    private func clearCache() {
        // TODO: Implement cache clearing logic
        print("Cache cleared")
    }
}

struct SettingsSection<Content: View>: View {
    let title: String
    let content: Content
    
    init(title: String, @ViewBuilder content: () -> Content) {
        self.title = title
        self.content = content()
    }
    
    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            Text(title)
                .font(.system(size: 18, weight: .semibold))
                .foregroundColor(.textPrimary)
                .padding(.horizontal, 4)
            
            VStack(spacing: 0) {
                content
            }
            .background(Color.cardBackground)
            .cornerRadius(16)
            .shadow(color: .black.opacity(0.05), radius: 8, x: 0, y: 2)
        }
    }
}

struct SettingsToggleRow: View {
    let icon: String
    let title: String
    let subtitle: String
    @Binding var isOn: Bool
    let color: Color
    
    var body: some View {
        HStack(spacing: 16) {
            Image(systemName: icon)
                .font(.system(size: 20))
                .foregroundColor(color)
                .frame(width: 24)
            
            VStack(alignment: .leading, spacing: 2) {
                Text(title)
                    .font(.system(size: 16, weight: .medium))
                    .foregroundColor(.textPrimary)
                
                Text(subtitle)
                    .font(.system(size: 14))
                    .foregroundColor(.textSecondary)
            }
            
            Spacer()
            
            Toggle("", isOn: $isOn)
                .labelsHidden()
                .tint(.tigerRed)
        }
        .padding(.horizontal, 20)
        .padding(.vertical, 16)
    }
}

struct SettingsActionRow: View {
    let icon: String
    let title: String
    let subtitle: String
    let color: Color
    let action: () -> Void
    
    var body: some View {
        Button(action: action) {
            HStack(spacing: 16) {
                Image(systemName: icon)
                    .font(.system(size: 20))
                    .foregroundColor(color)
                    .frame(width: 24)
                
                VStack(alignment: .leading, spacing: 2) {
                    Text(title)
                        .font(.system(size: 16, weight: .medium))
                        .foregroundColor(.textPrimary)
                    
                    Text(subtitle)
                        .font(.system(size: 14))
                        .foregroundColor(.textSecondary)
                }
                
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
    SettingsView(userViewModel: UserViewModel())
        .environmentObject(ThemeManager())
}