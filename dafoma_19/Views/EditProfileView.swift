//
//  EditProfileView.swift
//  TigerBlazers
//
//  Created by Вячеслав on 8/7/25.
//

import SwiftUI

struct EditProfileView: View {
    @Environment(\.presentationMode) var presentationMode
    @ObservedObject var userViewModel: UserViewModel
    
    @State private var firstName: String = ""
    @State private var lastName: String = ""
    @State private var username: String = ""
    @State private var bio: String = ""
    @State private var experienceLevel: String = ""
    @State private var profileVisibility: ProfileVisibility = .publicProfile
    @State private var showingImagePicker = false
    
    let experienceLevels = ["Beginner", "Intermediate", "Advanced", "Expert"]
    
    var body: some View {
        NavigationView {
            ScrollView {
                VStack(spacing: 24) {
                    // Profile Photo Section
                    VStack(spacing: 16) {
                        Button {
                            showingImagePicker = true
                        } label: {
                            ZStack {
                                Circle()
                                    .fill(Color.tigerRed.opacity(0.1))
                                    .frame(width: 120, height: 120)
                                
                                if let user = userViewModel.currentUser, let imageURL = user.profileImageURL {
                                    // In a real app, you'd convert Data to Image
                                    Image(systemName: "person.fill")
                                        .font(.system(size: 50))
                                        .foregroundColor(.tigerRed)
                                } else {
                                    Image(systemName: "person.fill")
                                        .font(.system(size: 50))
                                        .foregroundColor(.tigerRed)
                                }
                                
                                // Camera overlay
                                VStack {
                                    Spacer()
                                    HStack {
                                        Spacer()
                                        Circle()
                                            .fill(Color.tigerRed)
                                            .frame(width: 32, height: 32)
                                            .overlay(
                                                Image(systemName: "camera.fill")
                                                    .font(.system(size: 16))
                                                    .foregroundColor(.white)
                                            )
                                            .offset(x: -8, y: -8)
                                    }
                                }
                            }
                        }
                        
                        Text("Tap to change photo")
                            .font(.system(size: 14, weight: .medium))
                            .foregroundColor(.textSecondary)
                    }
                    .padding(.top, 20)
                    
                    // Form Fields
                    VStack(spacing: 20) {
                        // Personal Info Section
                        VStack(alignment: .leading, spacing: 16) {
                            Text("Personal Information")
                                .font(.system(size: 18, weight: .semibold))
                                .foregroundColor(.textPrimary)
                            
                            VStack(spacing: 16) {
                                CustomTextField(title: "First Name", text: $firstName)
                                CustomTextField(title: "Last Name", text: $lastName)
                                CustomTextField(title: "Username", text: $username)
                                CustomTextField(title: "Bio", text: $bio, isMultiLine: true)
                            }
                        }
                        
                        // Experience Level Section
                        VStack(alignment: .leading, spacing: 16) {
                            Text("Experience Level")
                                .font(.system(size: 18, weight: .semibold))
                                .foregroundColor(.textPrimary)
                            
                            VStack(spacing: 8) {
                                ForEach(experienceLevels, id: \.self) { level in
                                    Button {
                                        experienceLevel = level
                                    } label: {
                                        HStack {
                                            Image(systemName: experienceLevel == level ? "checkmark.circle.fill" : "circle")
                                                .foregroundColor(experienceLevel == level ? .tigerRed : .textSecondary)
                                            
                                            Text(level)
                                                .font(.system(size: 16, weight: .medium))
                                                .foregroundColor(.textPrimary)
                                            
                                            Spacer()
                                        }
                                        .padding(.horizontal, 16)
                                        .padding(.vertical, 12)
                                        .background(Color.cardBackground)
                                        .cornerRadius(12)
                                    }
                                    .buttonStyle(PlainButtonStyle())
                                }
                            }
                        }
                        
                        // Privacy Section
                        VStack(alignment: .leading, spacing: 16) {
                            Text("Privacy")
                                .font(.system(size: 18, weight: .semibold))
                                .foregroundColor(.textPrimary)
                            
                            VStack(spacing: 8) {
                                ForEach(ProfileVisibility.allCases, id: \.self) { visibility in
                                    Button {
                                        profileVisibility = visibility
                                    } label: {
                                        HStack {
                                            Image(systemName: profileVisibility == visibility ? "checkmark.circle.fill" : "circle")
                                                .foregroundColor(profileVisibility == visibility ? .tigerRed : .textSecondary)
                                            
                                            VStack(alignment: .leading, spacing: 2) {
                                                Text(visibility.displayName)
                                                    .font(.system(size: 16, weight: .medium))
                                                    .foregroundColor(.textPrimary)
                                                
                                                Text(privacyDescription(for: visibility))
                                                    .font(.system(size: 14))
                                                    .foregroundColor(.textSecondary)
                                            }
                                            
                                            Spacer()
                                        }
                                        .padding(.horizontal, 16)
                                        .padding(.vertical, 12)
                                        .background(Color.cardBackground)
                                        .cornerRadius(12)
                                    }
                                    .buttonStyle(PlainButtonStyle())
                                }
                            }
                        }
                    }
                    
                    Spacer(minLength: 100)
                }
                .padding(.horizontal, 20)
            }
            .background(Color.backgroundPrimary)
            .navigationTitle("Edit Profile")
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
                        saveProfile()
                    }
                    .foregroundColor(.tigerRed)
                }
            }
        }
        .sheet(isPresented: $showingImagePicker) {
            ImagePicker { _ in
                // Handle image selection
            }
        }
        .onAppear {
            loadCurrentUserData()
        }
    }
    
    private func loadCurrentUserData() {
        guard let user = userViewModel.currentUser else { return }
        firstName = user.firstName
        lastName = user.lastName
        username = user.username
        bio = user.bio ?? ""
        experienceLevel = user.experienceLevel
        profileVisibility = user.profileVisibility
    }
    
    private func saveProfile() {
        userViewModel.updateProfile(
            firstName: firstName,
            lastName: lastName,
            username: username,
            bio: bio,
            experienceLevel: experienceLevel,
            profileVisibility: profileVisibility
        )
        presentationMode.wrappedValue.dismiss()
    }
    
    private func privacyDescription(for visibility: ProfileVisibility) -> String {
        switch visibility {
        case .publicProfile:
            return "Anyone can see your profile"
        case .friendsOnly:
            return "Only your buddies can see your profile"
        case .privateProfile:
            return "Your profile is hidden from others"
        }
    }
}

struct CustomTextField: View {
    let title: String
    @Binding var text: String
    var isMultiLine: Bool = false
    
    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text(title)
                .font(.system(size: 14, weight: .semibold))
                .foregroundColor(.textSecondary)
            
            if isMultiLine {
                TextEditor(text: $text)
                    .frame(minHeight: 80)
                    .padding(.horizontal, 16)
                    .padding(.vertical, 12)
                    .background(Color.cardBackground)
                    .cornerRadius(12)
                    .overlay(
                        RoundedRectangle(cornerRadius: 12)
                            .stroke(Color.textSecondary.opacity(0.2), lineWidth: 1)
                    )
            } else {
                TextField("", text: $text)
                    .textFieldStyle(PlainTextFieldStyle())
                    .padding(.horizontal, 16)
                    .padding(.vertical, 12)
                    .background(Color.cardBackground)
                    .cornerRadius(12)
                    .overlay(
                        RoundedRectangle(cornerRadius: 12)
                            .stroke(Color.textSecondary.opacity(0.2), lineWidth: 1)
                    )
            }
        }
    }
}

struct ImagePicker: UIViewControllerRepresentable {
    let onImageSelected: (UIImage) -> Void
    
    func makeUIViewController(context: Context) -> UIImagePickerController {
        let picker = UIImagePickerController()
        picker.delegate = context.coordinator
        picker.sourceType = .photoLibrary
        return picker
    }
    
    func updateUIViewController(_ uiViewController: UIImagePickerController, context: Context) {}
    
    func makeCoordinator() -> Coordinator {
        Coordinator(onImageSelected: onImageSelected)
    }
    
    class Coordinator: NSObject, UIImagePickerControllerDelegate, UINavigationControllerDelegate {
        let onImageSelected: (UIImage) -> Void
        
        init(onImageSelected: @escaping (UIImage) -> Void) {
            self.onImageSelected = onImageSelected
        }
        
        func imagePickerController(_ picker: UIImagePickerController, didFinishPickingMediaWithInfo info: [UIImagePickerController.InfoKey: Any]) {
            if let image = info[.originalImage] as? UIImage {
                onImageSelected(image)
            }
            picker.dismiss(animated: true)
        }
        
        func imagePickerControllerDidCancel(_ picker: UIImagePickerController) {
            picker.dismiss(animated: true)
        }
    }
}

#Preview {
    EditProfileView(userViewModel: UserViewModel())
}
