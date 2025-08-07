//
//  CreateJournalEntryView.swift
//  TigerBlazers
//
//  Created by Вячеслав on 8/7/25.
//

import SwiftUI
import CoreLocation

struct CreateJournalEntryView: View {
    @Environment(\.presentationMode) var presentationMode
    let onSave: (JournalEntry) -> Void
    
    @State private var title: String = ""
    @State private var content: String = ""
    @State private var location: String = ""
    @State private var selectedMood: JournalEntry.Mood = .good
    @State private var selectedWeather: JournalEntry.Weather = .sunny
    @State private var date = Date()
    @State private var difficulty: DifficultyLevel = .easy
    @State private var achievements: String = ""
    @State private var challenges: String = ""
    @State private var highlights: String = ""
    @State private var tips: String = ""
    @State private var showingAlert = false
    @State private var alertMessage = ""
    
    var body: some View {
        NavigationView {
            ScrollView {
                VStack(spacing: 24) {
                    basicInformationSection
                    moodAndWeatherSection
                    difficultyAndDetailsSection
                }
                .padding(.horizontal, 20)
                .padding(.top, 16)
                .padding(.bottom, 100)
            }
            .navigationTitle("New Journal Entry")
            .navigationBarTitleDisplayMode(.large)
            .navigationBarBackButtonHidden(true)
            .toolbar {
                ToolbarItem(placement: .navigationBarLeading) {
                    Button("Cancel") {
                        presentationMode.wrappedValue.dismiss()
                    }
                    .foregroundColor(.tigerRed)
                }
                
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button("Save") {
                        createJournalEntry()
                    }
                    .foregroundColor(.tigerRed)
                    .font(.system(size: 16, weight: .semibold))
                    .disabled(!isValidEntry)
                }
            }
        }
        .alert("Error", isPresented: $showingAlert) {
            Button("OK") { }
        } message: {
            Text(alertMessage)
        }
    }
    
    private var basicInformationSection: some View {
        SectionCard(title: "Basic Information") {
            VStack(spacing: 16) {
                CustomTextField(title: "Title", text: $title)
                
                CustomTextField(title: "Adventure Description", text: $content, isMultiLine: true)
                
                CustomTextField(title: "Location", text: $location)
                
                VStack(alignment: .leading, spacing: 8) {
                    Text("Date")
                        .font(.system(size: 14, weight: .semibold))
                        .foregroundColor(.textSecondary)
                    
                    DatePicker("", selection: $date, displayedComponents: .date)
                        .datePickerStyle(CompactDatePickerStyle())
                        .labelsHidden()
                }
            }
        }
    }
    
    private var moodAndWeatherSection: some View {
        SectionCard(title: "Mood & Weather") {
            VStack(spacing: 20) {
                // Mood Selection
                VStack(alignment: .leading, spacing: 12) {
                    Text("Your Mood")
                        .font(.system(size: 14, weight: .semibold))
                        .foregroundColor(.textSecondary)
                    
                    LazyVGrid(columns: [
                        GridItem(.flexible()),
                        GridItem(.flexible()),
                        GridItem(.flexible())
                    ], spacing: 12) {
                        ForEach(JournalEntry.Mood.allCases, id: \.self) { mood in
                            MoodButton(
                                mood: mood,
                                isSelected: selectedMood == mood
                            ) {
                                selectedMood = mood
                            }
                        }
                    }
                }
                
                // Weather Selection
                VStack(alignment: .leading, spacing: 12) {
                    Text("Weather Conditions")
                        .font(.system(size: 14, weight: .semibold))
                        .foregroundColor(.textSecondary)
                    
                    LazyVGrid(columns: [
                        GridItem(.flexible()),
                        GridItem(.flexible()),
                        GridItem(.flexible())
                    ], spacing: 12) {
                        ForEach(JournalEntry.Weather.allCases, id: \.self) { weather in
                            WeatherButton(
                                weather: weather,
                                isSelected: selectedWeather == weather
                            ) {
                                selectedWeather = weather
                            }
                        }
                    }
                }
            }
        }
    }
    
    private var difficultyAndDetailsSection: some View {
        VStack(spacing: 24) {
            // Difficulty Assessment
            SectionCard(title: "Difficulty Assessment") {
                VStack(alignment: .leading, spacing: 12) {
                    Text("How would you rate the difficulty?")
                        .font(.system(size: 14, weight: .semibold))
                        .foregroundColor(.textSecondary)
                    
                    LazyVGrid(columns: [
                        GridItem(.flexible()),
                        GridItem(.flexible())
                    ], spacing: 12) {
                        ForEach(DifficultyLevel.allCases, id: \.self) { level in
                            DifficultyButton(
                                difficulty: level,
                                isSelected: difficulty == level
                            ) {
                                difficulty = level
                            }
                        }
                    }
                }
            }
            
            // Detailed Experience
            SectionCard(title: "Experience Details") {
                VStack(spacing: 16) {
                    CustomTextField(title: "Achievements", text: $achievements, isMultiLine: true)
                    
                    CustomTextField(title: "Challenges & Difficulties", text: $challenges, isMultiLine: true)
                    
                    CustomTextField(title: "Best Moments", text: $highlights, isMultiLine: true)
                    
                    CustomTextField(title: "Tips for Future Travelers", text: $tips, isMultiLine: true)
                }
            }
        }
    }
    
    private var isValidEntry: Bool {
        !title.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty &&
        !content.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty &&
        !location.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty
    }
    
    private func createJournalEntry() {
        guard isValidEntry else {
            alertMessage = "Пожалуйста, заполните все обязательные поля"
            showingAlert = true
            return
        }
        
        // Создаем новую запись в журнале
        let newEntry = JournalEntry(
            title: title.trimmingCharacters(in: .whitespacesAndNewlines),
            content: content.trimmingCharacters(in: .whitespacesAndNewlines),
            location: location.trimmingCharacters(in: .whitespacesAndNewlines),
            date: date,
            mood: selectedMood,
            weather: selectedWeather,
            difficulty: difficulty,
            achievements: achievements.trimmingCharacters(in: .whitespacesAndNewlines),
            challenges: challenges.trimmingCharacters(in: .whitespacesAndNewlines),
            highlights: highlights.trimmingCharacters(in: .whitespacesAndNewlines),
            tips: tips.trimmingCharacters(in: .whitespacesAndNewlines)
        )
        
        // Сохраняем запись через callback
        onSave(newEntry)
        
        // Закрываем экран
        presentationMode.wrappedValue.dismiss()
    }
}

struct MoodButton: View {
    let mood: JournalEntry.Mood
    let isSelected: Bool
    let action: () -> Void
    
    var body: some View {
        Button(action: action) {
            VStack(spacing: 8) {
                Text(mood.emoji)
                    .font(.system(size: 32))
                
                Text(mood.displayName)
                    .font(.system(size: 12, weight: .medium))
                    .foregroundColor(isSelected ? .white : .textPrimary)
                    .multilineTextAlignment(.center)
            }
            .frame(maxWidth: .infinity)
            .padding(.vertical, 16)
            .background(isSelected ? Color.tigerRed : Color.cardBackground)
            .cornerRadius(12)
            .overlay(
                RoundedRectangle(cornerRadius: 12)
                    .stroke(Color.tigerRed, lineWidth: isSelected ? 0 : 1)
            )
        }
        .buttonStyle(PlainButtonStyle())
    }
}

struct WeatherButton: View {
    let weather: JournalEntry.Weather
    let isSelected: Bool
    let action: () -> Void
    
    var body: some View {
        Button(action: action) {
            VStack(spacing: 8) {
                Image(systemName: weather.icon)
                    .font(.system(size: 24))
                    .foregroundColor(isSelected ? .white : weather.color)
                
                Text(weather.displayName)
                    .font(.system(size: 12, weight: .medium))
                    .foregroundColor(isSelected ? .white : .textPrimary)
                    .multilineTextAlignment(.center)
            }
            .frame(maxWidth: .infinity)
            .padding(.vertical, 16)
            .background(isSelected ? weather.color : Color.cardBackground)
            .cornerRadius(12)
            .overlay(
                RoundedRectangle(cornerRadius: 12)
                    .stroke(weather.color, lineWidth: isSelected ? 0 : 1)
            )
        }
        .buttonStyle(PlainButtonStyle())
    }
}



#Preview {
    CreateJournalEntryView { _ in }
}
