//
//  CreateActivityView.swift
//  TigerBlazers
//
//  Created by Вячеслав on 8/7/25.
//

import SwiftUI
import CoreLocation

struct CreateActivityView: View {
    @Environment(\.presentationMode) var presentationMode
    @ObservedObject var activityViewModel: ActivityViewModel
    
    @State private var title: String = ""
    @State private var description: String = ""
    @State private var location: String = ""
    @State private var selectedType: ActivityType = .hiking
    @State private var selectedDifficulty: DifficultyLevel = .easy
    @State private var date = Date()
    @State private var duration: String = "60"
    @State private var cost: String = ""
    @State private var maxParticipants: String = "6"
    @State private var equipment: String = ""
    @State private var meetingPoint: String = ""
    @State private var requirements: String = ""
    @State private var isPublic = true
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
                                Text("Activity Name")
                                    .font(.system(size: 14, weight: .semibold))
                                    .foregroundColor(.gray)
                                TextField("Belukha Peak Ascent", text: $title)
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
                                Text("Location")
                                    .font(.system(size: 14, weight: .semibold))
                                    .foregroundColor(.gray)
                                TextField("Belukha Mountain, Altai", text: $location)
                                    .textFieldStyle(RoundedBorderTextFieldStyle())
                            }
                        }
                    }
                    
                    // Type & Difficulty
                    SectionCard(title: "Type & Difficulty") {
                        VStack(spacing: 16) {
                            // Activity Type Selection
                            VStack(alignment: .leading, spacing: 12) {
                                Text("Activity Type")
                                    .font(.system(size: 14, weight: .semibold))
                                    .foregroundColor(.textSecondary)
                                
                                LazyVGrid(columns: [
                                    GridItem(.flexible()),
                                    GridItem(.flexible()),
                                    GridItem(.flexible())
                                ], spacing: 12) {
                                    ForEach(ActivityType.allCases, id: \.self) { type in
                                        ActivityTypeButton(
                                            type: type,
                                            isSelected: selectedType == type
                                        ) {
                                            selectedType = type
                                        }
                                    }
                                }
                            }
                            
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
                        }
                    }
                    
                    // Date & Time
                    SectionCard(title: "Дата и время") {
                        VStack(spacing: 16) {
                            VStack(alignment: .leading, spacing: 8) {
                                Text("Дата и время")
                                    .font(.system(size: 14, weight: .semibold))
                                    .foregroundColor(.textSecondary)
                                
                                DatePicker("", selection: $date, displayedComponents: [.date, .hourAndMinute])
                                    .datePickerStyle(CompactDatePickerStyle())
                                    .labelsHidden()
                            }
                            
                            VStack(alignment: .leading, spacing: 8) {
                                Text("Продолжительность (минуты)")
                                    .font(.system(size: 14, weight: .semibold))
                                    .foregroundColor(.gray)
                                TextField("180", text: $duration)
                                    .textFieldStyle(RoundedBorderTextFieldStyle())
                                    .keyboardType(.numberPad)
                            }
                        }
                    }
                    
                    // Details
                    SectionCard(title: "Детали") {
                        VStack(spacing: 16) {
                            VStack(alignment: .leading, spacing: 8) {
                                Text("Стоимость участия (₽)")
                                    .font(.system(size: 14, weight: .semibold))
                                    .foregroundColor(.gray)
                                TextField("1500", text: $cost)
                                    .textFieldStyle(RoundedBorderTextFieldStyle())
                                    .keyboardType(.numberPad)
                            }
                            
                            VStack(alignment: .leading, spacing: 8) {
                                Text("Максимум участников")
                                    .font(.system(size: 14, weight: .semibold))
                                    .foregroundColor(.gray)
                                TextField("8", text: $maxParticipants)
                                    .textFieldStyle(RoundedBorderTextFieldStyle())
                                    .keyboardType(.numberPad)
                            }
                            
                            VStack(alignment: .leading, spacing: 8) {
                                Text("Место встречи")
                                    .font(.system(size: 14, weight: .semibold))
                                    .foregroundColor(.gray)
                                TextField("Автовокзал, 08:00", text: $meetingPoint)
                                    .textFieldStyle(RoundedBorderTextFieldStyle())
                            }
                            
                            VStack(alignment: .leading, spacing: 8) {
                                Text("Необходимое снаряжение")
                                    .font(.system(size: 14, weight: .semibold))
                                    .foregroundColor(.gray)
                                TextEditor(text: $equipment)
                                    .frame(minHeight: 80)
                                    .overlay(
                                        RoundedRectangle(cornerRadius: 8)
                                            .stroke(Color.gray.opacity(0.3))
                                    )
                            }
                            
                            VStack(alignment: .leading, spacing: 8) {
                                Text("Требования к участникам")
                                    .font(.system(size: 14, weight: .semibold))
                                    .foregroundColor(.gray)
                                TextEditor(text: $requirements)
                                    .frame(minHeight: 80)
                                    .overlay(
                                        RoundedRectangle(cornerRadius: 8)
                                            .stroke(Color.gray.opacity(0.3))
                                    )
                            }
                        }
                    }
                    
                    // Privacy Settings
                    SectionCard(title: "Настройки") {
                        VStack(spacing: 16) {
                            HStack {
                                VStack(alignment: .leading, spacing: 4) {
                                    Text("Публичная активность")
                                        .font(.system(size: 16, weight: .medium))
                                        .foregroundColor(.textPrimary)
                                    
                                    Text("Другие пользователи смогут найти и присоединиться")
                                        .font(.system(size: 14))
                                        .foregroundColor(.textSecondary)
                                }
                                
                                Spacer()
                                
                                Toggle("", isOn: $isPublic)
                                    .labelsHidden()
                                    .tint(.tigerRed)
                            }
                        }
                    }
                    
                    Spacer(minLength: 100)
                }
                .padding(.horizontal, 20)
            }
            .background(Color.backgroundPrimary)
            .navigationTitle("New Activity")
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
                        createActivity()
                    }
                    .foregroundColor(.tigerRed)
                    .font(.system(size: 16, weight: .semibold))
                    .disabled(!isValidActivity)
                }
            }
        }
        .alert("Error", isPresented: $showingAlert) {
            Button("OK") { }
        } message: {
            Text(alertMessage)
        }
    }
    
    private var isValidActivity: Bool {
        !title.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty &&
        !location.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty &&
        !duration.isEmpty &&
        (Int(duration) ?? 0) > 0
    }
    
    private func createActivity() {
        guard isValidActivity else {
            alertMessage = "Пожалуйста, заполните все обязательные поля"
            showingAlert = true
            return
        }
        
        guard let durationInt = Int(duration), durationInt > 0 else {
            alertMessage = "Введите корректную продолжительность"
            showingAlert = true
            return
        }
        
        // Создаем новую активность
        let newActivity = Activity(
            title: title.trimmingCharacters(in: .whitespacesAndNewlines),
            description: description.trimmingCharacters(in: .whitespacesAndNewlines),
            type: selectedType,
            location: location.trimmingCharacters(in: .whitespacesAndNewlines),
            date: date,
            duration: durationInt,
            difficulty: selectedDifficulty,
            cost: Double(cost) ?? 0,
            maxParticipants: Int(maxParticipants) ?? 6,
            meetingPoint: meetingPoint.trimmingCharacters(in: .whitespacesAndNewlines),
            equipment: equipment.trimmingCharacters(in: .whitespacesAndNewlines),
            requirements: requirements.trimmingCharacters(in: .whitespacesAndNewlines),
            isPublic: isPublic
        )
        
        // Добавляем активность через ViewModel
        activityViewModel.addActivity(newActivity)
        
        // Закрываем экран
        presentationMode.wrappedValue.dismiss()
    }
}

struct ActivityTypeButton: View {
    let type: ActivityType
    let isSelected: Bool
    let action: () -> Void
    
    var body: some View {
        Button(action: action) {
            VStack(spacing: 6) {
                Image(systemName: type.icon)
                    .font(.system(size: 20))
                    .foregroundColor(isSelected ? .white : .tigerRed)
                
                Text(type.displayName)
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
    CreateActivityView(activityViewModel: ActivityViewModel())
}