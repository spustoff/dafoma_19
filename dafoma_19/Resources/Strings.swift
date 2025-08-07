//
//  Strings.swift
//  TigerBlazers
//
//  Created by Вячеслав on 8/7/25.
//

import Foundation

enum Strings {
    // MARK: - App General
    enum General {
        static let appName = "TigerBlazers"
        static let welcome = "Welcome"
        static let getStarted = "Get Started"
        static let next = "Next"
        static let skip = "Skip"
        static let done = "Done"
        static let save = "Save"
        static let cancel = "Cancel"
        static let delete = "Delete"
        static let edit = "Edit"
        static let back = "Back"
        static let loading = "Loading..."
        static let retry = "Retry"
        static let error = "Error"
        static let success = "Success"
    }
    
    // MARK: - Onboarding
    enum Onboarding {
        static let welcomeTitle = "Welcome to TigerBlazers"
        static let welcomeSubtitle = "Your ultimate adventure companion for sports and travel"
        static let plannerFeatureTitle = "Adventure Planner"
        static let plannerFeatureDescription = "Create custom itineraries combining travel and local sports activities with AI-powered suggestions."
        static let hubFeatureTitle = "Sports Activity Hub"
        static let hubFeatureDescription = "Discover nearby sporting events, participate in activities, and collect digital badges."
        static let journalFeatureTitle = "Travel-Sports Journal"
        static let journalFeatureDescription = "Document your adventures with photos, notes, and achievements to share with friends."
        static let buddyFeatureTitle = "Adventure Buddy Finder"
        static let buddyFeatureDescription = "Connect with like-minded travelers and plan group adventures together."
    }
    
    // MARK: - Navigation
    enum Navigation {
        static let planner = "Planner"
        static let activities = "Activities"
        static let journal = "Journal"
        static let buddies = "Buddies"
        static let profile = "Profile"
    }
    
    // MARK: - Trip Planner
    enum TripPlanner {
        static let title = "Adventure Planner"
        static let createTrip = "Create New Trip"
        static let tripTitle = "Trip Title"
        static let destination = "Destination"
        static let startDate = "Start Date"
        static let endDate = "End Date"
        static let description = "Description"
        static let addActivity = "Add Activity"
        static let myTrips = "My Trips"
        static let upcomingTrips = "Upcoming Trips"
        static let pastTrips = "Past Trips"
        static let tripDetails = "Trip Details"
        static let editTrip = "Edit Trip"
        static let deleteTrip = "Delete Trip"
    }
    
    // MARK: - Activities
    enum Activities {
        static let title = "Activities"
        static let nearbyActivities = "Nearby Activities"
        static let joinActivity = "Join Activity"
        static let createActivity = "Create Activity"
        static let activityDetails = "Activity Details"
        static let participants = "Participants"
        static let difficulty = "Difficulty"
        static let duration = "Duration"
        static let location = "Location"
        static let equipment = "Equipment Needed"
        static let weather = "Weather Dependent"
        static let myActivities = "My Activities"
        static let upcomingActivities = "Upcoming"
        static let pastActivities = "Completed"
    }
    
    // MARK: - Journal
    enum Journal {
        static let title = "Journal"
        static let addEntry = "Add Entry"
        static let myEntries = "My Entries"
        static let tripJournal = "Trip Journal"
        static let addPhoto = "Add Photo"
        static let addNote = "Add Note"
        static let shareEntry = "Share Entry"
        static let entryTitle = "Entry Title"
        static let entryDescription = "Description"
        static let photos = "Photos"
        static let notes = "Notes"
    }
    
    // MARK: - Buddy Finder
    enum BuddyFinder {
        static let title = "Adventure Buddies"
        static let findBuddies = "Find Buddies"
        static let myBuddies = "My Buddies"
        static let buddyRequests = "Buddy Requests"
        static let sendRequest = "Send Buddy Request"
        static let acceptRequest = "Accept"
        static let declineRequest = "Decline"
        static let chat = "Chat"
        static let startChat = "Start Chat"
        static let groupChat = "Group Chat"
        static let createGroup = "Create Group"
        static let inviteBuddies = "Invite Buddies"
    }
    
    // MARK: - Profile
    enum Profile {
        static let title = "Profile"
        static let editProfile = "Edit Profile"
        static let settings = "Settings"
        static let about = "About"
        static let privacy = "Privacy"
        static let notifications = "Notifications"
        static let logout = "Logout"
        static let username = "Username"
        static let email = "Email"
        static let firstName = "First Name"
        static let lastName = "Last Name"
        static let bio = "Bio"
        static let fitnessLevel = "Fitness Level"
        static let preferredActivities = "Preferred Activities"
        static let badges = "Badges"
        static let achievements = "Achievements"
        static let stats = "Statistics"
    }
    
    // MARK: - Errors
    enum Errors {
        static let general = "Something went wrong. Please try again."
        static let network = "Network error. Please check your connection."
        static let invalidInput = "Please check your input and try again."
        static let permissionDenied = "Permission denied. Please check app settings."
        static let locationUnavailable = "Location services unavailable."
        static let saveFailed = "Failed to save. Please try again."
        static let loadFailed = "Failed to load data. Please try again."
    }
}