//
//  CreateTripView.swift
//  TigerBlazers
//
//  Created by Вячеслав on 8/7/25.
//

import SwiftUI
import CoreLocation

struct CreateTripView: View {
    @Environment(\.presentationMode) var presentationMode
    @ObservedObject var tripViewModel: TripViewModel
    
    @State private var title: String = ""
    @State private var description: String = ""
    @State private var destination: String = ""
    @State private var startDate = Date()
    @State private var endDate = Date().addingTimeInterval(86400) // +1 day
    @State private var selectedDifficulty: DifficultyLevel = .easy
    @State private var selectedActivities: Set<ActivityType> = []
    @State private var estimatedCost: String = ""
    @State private var maxParticipants: String = "4"
    @State private var isPublic = true
    @State private var notes: String = ""
    @State private var showingAlert = false
    @State private var alertMessage = ""
    
    var body: some View {
        NavigationView {
            ScrollView {
                VStack(spacing: 24) {
                    // Basic Information
                    SectionCard(title: "Basic Information") {
                        VStack(spacing: 16) {
                            VStack(alignment: .leading, spacing: 8) {
                                Text("Trip Name")
                                    .font(.system(size: 14, weight: .semibold))
                                    .foregroundColor(.gray)
                                TextField("Altai Mountains Expedition", text: $title)
                                    .textFieldStyle(RoundedBorderTextFieldStyle())
                            }
                            
                            VStack(alignment: .leading, spacing: 8) {
                                Text("Description")
                                    .font(.system(size: 14, weight: .semibold))
                                    .foregroundColor(.gray)
                                TextEditor(text: $description)
                                    .frame(minHeight: 80)
                                    .overlay(
                                        RoundedRectangle(cornerRadius: 8)
                                            .stroke(Color.gray.opacity(0.3))
                                    )
                            }
                            
                            VStack(alignment: .leading, spacing: 8) {
                                Text("Destination")
                                    .font(.system(size: 14, weight: .semibold))
                                    .foregroundColor(.gray)
                                TextField("Altai, Russia", text: $destination)
                                    .textFieldStyle(RoundedBorderTextFieldStyle())
                            }
                        }
                    }
                    
                    // Dates Section
                    SectionCard(title: "Dates") {
                        VStack(spacing: 16) {
                            VStack(alignment: .leading, spacing: 8) {
                                Text("Start Date")
                                    .font(.system(size: 14, weight: .semibold))
                                    .foregroundColor(.textSecondary)
                                
                                DatePicker("", selection: $startDate, displayedComponents: .date)
                                    .datePickerStyle(CompactDatePickerStyle())
                                    .labelsHidden()
                            }
                            
                            VStack(alignment: .leading, spacing: 8) {
                                Text("End Date")
                                    .font(.system(size: 14, weight: .semibold))
                                    .foregroundColor(.textSecondary)
                                
                                DatePicker("", selection: $endDate, displayedComponents: .date)
                                    .datePickerStyle(CompactDatePickerStyle())
                                    .labelsHidden()
                            }
                        }
                    }
                    
                    // Difficulty & Activities
                    SectionCard(title: "Difficulty & Activities") {
                        VStack(spacing: 16) {
                            // Difficulty Selection
                            VStack(alignment: .leading, spacing: 12) {
                                Text("Difficulty Level")
                                    .font(.system(size: 14, weight: .semibold))
                                    .foregroundColor(.textSecondary)
                                
                                LazyVGrid(columns: [
                                    GridItem(.flexible()),
                                    GridItem(.flexible())
                                ], spacing: 12) {
                                    ForEach(DifficultyLevel.allCases, id: \.self) { difficulty in
                                        DifficultyButton(
                                            difficulty: difficulty,
                                            isSelected: selectedDifficulty == difficulty
                                        ) {
                                            selectedDifficulty = difficulty
                                        }
                                    }
                                }
                            }
                            
                            // Activity Selection
                            VStack(alignment: .leading, spacing: 12) {
                                Text("Activity Types")
                                    .font(.system(size: 14, weight: .semibold))
                                    .foregroundColor(.textSecondary)
                                
                                LazyVGrid(columns: [
                                    GridItem(.flexible()),
                                    GridItem(.flexible()),
                                    GridItem(.flexible())
                                ], spacing: 12) {
                                    ForEach(ActivityType.allCases, id: \.self) { activity in
                                        ActivityChip(
                                            activity: activity,
                                            isSelected: selectedActivities.contains(activity)
                                        ) {
                                            if selectedActivities.contains(activity) {
                                                selectedActivities.remove(activity)
                                            } else {
                                                selectedActivities.insert(activity)
                                            }
                                        }
                                    }
                                }
                            }
                        }
                    }
                    
                    // Additional Details
                    SectionCard(title: "Additional Information") {
                        VStack(spacing: 16) {
                            VStack(alignment: .leading, spacing: 8) {
                                Text("Estimated Cost (₽)")
                                    .font(.system(size: 14, weight: .semibold))
                                    .foregroundColor(.gray)
                                TextField("25000", text: $estimatedCost)
                                    .textFieldStyle(RoundedBorderTextFieldStyle())
                                    .keyboardType(.numberPad)
                            }
                            
                            VStack(alignment: .leading, spacing: 8) {
                                Text("Max Participants")
                                    .font(.system(size: 14, weight: .semibold))
                                    .foregroundColor(.gray)
                                TextField("4", text: $maxParticipants)
                                    .textFieldStyle(RoundedBorderTextFieldStyle())
                                    .keyboardType(.numberPad)
                            }
                            
                            // Privacy Toggle
                            HStack {
                                VStack(alignment: .leading, spacing: 4) {
                                    Text("Public Trip")
                                        .font(.system(size: 16, weight: .medium))
                                        .foregroundColor(.textPrimary)
                                    
                                    Text("Other users will be able to find this trip")
                                        .font(.system(size: 14))
                                        .foregroundColor(.textSecondary)
                                }
                                
                                Spacer()
                                
                                Toggle("", isOn: $isPublic)
                                    .labelsHidden()
                                    .tint(.tigerRed)
                            }
                            
                            VStack(alignment: .leading, spacing: 8) {
                                Text("Additional Notes")
                                    .font(.system(size: 14, weight: .semibold))
                                    .foregroundColor(.gray)
                                TextEditor(text: $notes)
                                    .frame(minHeight: 80)
                                    .overlay(
                                        RoundedRectangle(cornerRadius: 8)
                                            .stroke(Color.gray.opacity(0.3))
                                    )
                            }
                        }
                    }
                    
                    Spacer(minLength: 100)
                }
                .padding(.horizontal, 20)
            }
            .background(Color.backgroundPrimary)
            .navigationTitle("New Trip")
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
                    Button("Create") {
                        createTrip()
                    }
                    .foregroundColor(.tigerRed)
                    .font(.system(size: 16, weight: .semibold))
                    .disabled(!isValidTrip)
                }
            }
        }
        .alert("Error", isPresented: $showingAlert) {
            Button("OK") { }
        } message: {
            Text(alertMessage)
        }
    }
    
    private var isValidTrip: Bool {
        !title.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty &&
        !destination.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty &&
        startDate <= endDate &&
        !selectedActivities.isEmpty
    }
    
    private func createTrip() {
        guard isValidTrip else {
            alertMessage = "Please fill in all required fields"
            showingAlert = true
            return
        }
        
        // Создаем новую поездку
        let newTrip = Trip(
            title: title.trimmingCharacters(in: .whitespacesAndNewlines),
            description: description.trimmingCharacters(in: .whitespacesAndNewlines),
            destination: destination.trimmingCharacters(in: .whitespacesAndNewlines),
            startDate: startDate,
            endDate: endDate,
            difficulty: selectedDifficulty,
            activities: Array(selectedActivities),
            estimatedCost: Double(estimatedCost) ?? 0,
            maxParticipants: Int(maxParticipants) ?? 4,
            isPublic: isPublic,
            notes: notes.trimmingCharacters(in: .whitespacesAndNewlines)
        )
        
        // Добавляем поездку через ViewModel
        tripViewModel.addTrip(newTrip)
        
        // Закрываем экран
        presentationMode.wrappedValue.dismiss()
    }
}

struct SectionCard<Content: View>: View {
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
            
            VStack(spacing: 16) {
                content
            }
            .padding(20)
            .background(Color.cardBackground)
            .cornerRadius(16)
            .shadow(color: .black.opacity(0.05), radius: 8, x: 0, y: 2)
        }
    }
}

struct DifficultyButton: View {
    let difficulty: DifficultyLevel
    let isSelected: Bool
    let action: () -> Void
    
    var body: some View {
        Button(action: action) {
            VStack(spacing: 8) {
                Image(systemName: difficulty.icon)
                    .font(.system(size: 24))
                    .foregroundColor(isSelected ? .white : difficulty.color)
                
                Text(difficulty.displayName)
                    .font(.system(size: 14, weight: .medium))
                    .foregroundColor(isSelected ? .white : .textPrimary)
            }
            .frame(maxWidth: .infinity)
            .padding(.vertical, 16)
            .background(isSelected ? difficulty.color : Color.cardBackground)
            .cornerRadius(12)
            .overlay(
                RoundedRectangle(cornerRadius: 12)
                    .stroke(difficulty.color, lineWidth: isSelected ? 0 : 1)
            )
        }
        .buttonStyle(PlainButtonStyle())
    }
}

struct ActivityChip: View {
    let activity: ActivityType
    let isSelected: Bool
    let action: () -> Void
    
    var body: some View {
        Button(action: action) {
            VStack(spacing: 6) {
                Image(systemName: activity.icon)
                    .font(.system(size: 20))
                    .foregroundColor(isSelected ? .white : .tigerRed)
                
                Text(activity.displayName)
                    .font(.system(size: 12, weight: .medium))
                    .foregroundColor(isSelected ? .white : .textPrimary)
                    .multilineTextAlignment(.center)
                    .fixedSize(horizontal: false, vertical: true)
            }
            .frame(maxWidth: .infinity, minHeight: 70)
            .padding(.horizontal, 8)
            .padding(.vertical, 12)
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







#Preview {
    CreateTripView(tripViewModel: TripViewModel())
}