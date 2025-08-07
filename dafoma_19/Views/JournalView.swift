//
//  JournalView.swift
//  TigerBlazers
//
//  Created by Вячеслав on 8/7/25.
//

import SwiftUI

struct JournalView: View {
    @State private var journalEntries: [JournalEntry] = JournalEntry.sampleEntries
    @State private var showingCreateEntry = false
    @State private var selectedEntry: JournalEntry?
    @State private var searchText = ""
    
    var body: some View {
        NavigationView {
            VStack(spacing: 0) {
                // Header
                headerView
                
                // Content
                if filteredEntries.isEmpty {
                    emptyStateView
                } else {
                    journalListView
                }
            }
            .background(Color.backgroundPrimary)
            .navigationBarHidden(true)
        }
        .sheet(isPresented: $showingCreateEntry) {
            CreateJournalEntryView { newEntry in
                journalEntries.append(newEntry)
            }
        }
        .sheet(item: $selectedEntry) { entry in
            JournalEntryDetailView(entry: entry)
        }
    }
    
    private var headerView: some View {
        VStack(spacing: 16) {
            HStack {
                Text(Strings.Journal.title)
                    .font(.system(size: 32, weight: .bold, design: .rounded))
                    .foregroundColor(.textPrimary)
                
                Spacer()
                
                Button {
                    showingCreateEntry = true
                } label: {
                    Image(systemName: "plus.circle.fill")
                        .font(.system(size: 28))
                        .foregroundColor(.goldenYellow)
                }
            }
            
            // Search Bar
            HStack {
                Image(systemName: "magnifyingglass")
                    .foregroundColor(.textSecondary)
                
                TextField("Search journal entries...", text: $searchText)
                    .textFieldStyle(PlainTextFieldStyle())
                
                if !searchText.isEmpty {
                    Button {
                        searchText = ""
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
    
    private var filteredEntries: [JournalEntry] {
        if searchText.isEmpty {
            return journalEntries.sorted { $0.date > $1.date }
        }
        return journalEntries.filter { entry in
            entry.title.localizedCaseInsensitiveContains(searchText) ||
            entry.content.localizedCaseInsensitiveContains(searchText) ||
            entry.location.localizedCaseInsensitiveContains(searchText)
        }.sorted { $0.date > $1.date }
    }
    
    private var emptyStateView: some View {
        VStack(spacing: 24) {
            Spacer()
            
            Image(systemName: "book.fill")
                .font(.system(size: 80, weight: .light))
                .foregroundColor(.goldenYellow.opacity(0.6))
            
            VStack(spacing: 12) {
                Text("Start Your Adventure Journal")
                    .font(.system(size: 24, weight: .bold, design: .rounded))
                    .foregroundColor(.textPrimary)
                
                Text("Document your adventures with photos, notes, and memories")
                    .font(.system(size: 16))
                    .foregroundColor(.textSecondary)
                    .multilineTextAlignment(.center)
                    .padding(.horizontal, 40)
            }
            
            Button {
                showingCreateEntry = true
            } label: {
                HStack {
                    Image(systemName: "plus")
                        .font(.system(size: 16, weight: .semibold))
                    Text("Add Entry")
                        .font(.system(size: 18, weight: .semibold))
                }
                .foregroundColor(.white)
                .frame(maxWidth: .infinity)
                .frame(height: 56)
                .background(
                    LinearGradient(
                        gradient: Gradient(colors: [.goldenYellow, .tigerRed]),
                        startPoint: .leading,
                        endPoint: .trailing
                    )
                )
                .cornerRadius(28)
                .shadow(color: .goldenYellow.opacity(0.3), radius: 8, x: 0, y: 4)
            }
            .padding(.horizontal, 40)
            
            Spacer()
        }
    }
    
    private var journalListView: some View {
        ScrollView {
            LazyVStack(spacing: 16) {
                ForEach(filteredEntries) { entry in
                    JournalEntryCardView(entry: entry) {
                        selectedEntry = entry
                    }
                }
            }
            .padding(.horizontal, 20)
            .padding(.bottom, 100)
        }
    }
}

struct JournalEntry: Identifiable {
    let id = UUID()
    var title: String
    var content: String
    var date: Date
    var location: String
    var photos: [String] = [] // URL strings
    var mood: Mood?
    var weather: Weather?
    var tags: [String] = []
    var activityType: ActivityType?
    var difficulty: DifficultyLevel = .easy
    var achievements: String = ""
    var challenges: String = ""
    var highlights: String = ""
    var tips: String = ""
    
    // Convenience initializer for CreateJournalEntryView
    init(title: String, content: String, location: String, date: Date, mood: Mood, weather: Weather, difficulty: DifficultyLevel, achievements: String, challenges: String, highlights: String, tips: String) {
        self.title = title
        self.content = content
        self.date = date
        self.location = location
        self.mood = mood
        self.weather = weather
        self.difficulty = difficulty
        self.achievements = achievements
        self.challenges = challenges
        self.highlights = highlights
        self.tips = tips
    }
    
    enum Mood: String, CaseIterable {
        case amazing = "amazing"
        case great = "great"
        case good = "good"
        case okay = "okay"
        case challenging = "challenging"
        
        var emoji: String {
            switch self {
            case .amazing: return "🤩"
            case .great: return "😄"
            case .good: return "😊"
            case .okay: return "😐"
            case .challenging: return "😅"
            }
        }
        
        var displayName: String {
            switch self {
            case .amazing: return "Потрясающе"
            case .great: return "Отлично"
            case .good: return "Хорошо"
            case .okay: return "Нормально"
            case .challenging: return "Сложно"
            }
        }
    }
    
    enum Weather: String, CaseIterable {
        case sunny = "sunny"
        case cloudy = "cloudy"
        case rainy = "rainy"
        case snowy = "snowy"
        case windy = "windy"
        
        var icon: String {
            switch self {
            case .sunny: return "sun.max.fill"
            case .cloudy: return "cloud.fill"
            case .rainy: return "cloud.rain.fill"
            case .snowy: return "cloud.snow.fill"
            case .windy: return "wind"
            }
        }
        
        var color: Color {
            switch self {
            case .sunny: return .yellow
            case .cloudy: return .gray
            case .rainy: return .blue
            case .snowy: return .white
            case .windy: return .green
            }
        }
        
        var displayName: String {
            switch self {
            case .sunny: return "Солнечно"
            case .cloudy: return "Облачно"
            case .rainy: return "Дождь"
            case .snowy: return "Снег"
            case .windy: return "Ветрено"
            }
        }
    }
    
    static let sampleEntries = [
        JournalEntry(
            title: "Amazing Hike in Yosemite",
            content: "Today was incredible! The sunrise from Half Dome was absolutely breathtaking. The trail was challenging but every step was worth it.",
            location: "Yosemite National Park",
            date: Date().addingTimeInterval(-86400),
            mood: .amazing,
            weather: .sunny,
            difficulty: .hard,
            achievements: "Reached the summit",
            challenges: "Steep climb",
            highlights: "Amazing sunrise view",
            tips: "Start early, bring water"
        ),
        JournalEntry(
            title: "Beach Cycling Adventure",
            content: "Perfect day for a coastal ride. The ocean breeze was refreshing and the views were spectacular throughout the entire route.",
            location: "Santa Monica, CA",
            date: Date().addingTimeInterval(-86400 * 3),
            mood: .great,
            weather: .cloudy,
            difficulty: .easy,
            achievements: "Completed 25km ride",
            challenges: "Strong headwind",
            highlights: "Beautiful ocean views",
            tips: "Check wind conditions"
        )
    ]
}

struct JournalEntryCardView: View {
    let entry: JournalEntry
    let onTap: () -> Void
    
    var body: some View {
        Button(action: onTap) {
            VStack(alignment: .leading, spacing: 16) {
                // Header
                HStack {
                    VStack(alignment: .leading, spacing: 4) {
                        Text(entry.title)
                            .font(.system(size: 18, weight: .bold))
                            .foregroundColor(.textPrimary)
                            .lineLimit(2)
                        
                        HStack(spacing: 8) {
                            Text(entry.location)
                                .font(.system(size: 14, weight: .medium))
                                .foregroundColor(.textSecondary)
                            
                            if let weather = entry.weather {
                                Image(systemName: weather.icon)
                                    .font(.system(size: 12))
                                    .foregroundColor(.textSecondary)
                            }
                        }
                    }
                    
                    Spacer()
                    
                    VStack(alignment: .trailing, spacing: 4) {
                        Text(entry.date, style: .date)
                            .font(.system(size: 12, weight: .medium))
                            .foregroundColor(.textSecondary)
                        
                        if let mood = entry.mood {
                            Text(mood.emoji)
                                .font(.system(size: 20))
                        }
                    }
                }
                
                // Content Preview
                Text(entry.content)
                    .font(.system(size: 14))
                    .foregroundColor(.textSecondary)
                    .lineLimit(3)
                
                // Tags and Activity Type
                HStack {
                    if let activityType = entry.activityType {
                        HStack(spacing: 4) {
                            Image(systemName: activityType.icon)
                                .font(.system(size: 12))
                                .foregroundColor(.tigerRed)
                            
                            Text(activityType.displayName)
                                .font(.system(size: 12, weight: .medium))
                                .foregroundColor(.tigerRed)
                        }
                        .padding(.horizontal, 8)
                        .padding(.vertical, 4)
                        .background(Color.tigerRed.opacity(0.1))
                        .cornerRadius(8)
                    }
                    
                    Spacer()
                    
                    if !entry.photos.isEmpty {
                        HStack(spacing: 4) {
                            Image(systemName: "photo")
                                .font(.system(size: 12))
                                .foregroundColor(.textSecondary)
                            
                            Text("\(entry.photos.count)")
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
}

// Placeholder views

struct JournalEntryDetailView: View {
    let entry: JournalEntry
    @Environment(\.dismiss) private var dismiss
    
    var body: some View {
        NavigationView {
            ScrollView {
                VStack(alignment: .leading, spacing: 20) {
                    Text(entry.title)
                        .font(.title)
                        .fontWeight(.bold)
                    
                    Text(entry.content)
                        .font(.body)
                    
                    // TODO: Add photos, detailed view
                    
                    Spacer(minLength: 100)
                }
                .padding()
            }
            .navigationTitle("Journal Entry")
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
    JournalView()
}