//
//  LocationPermissionView.swift
//  TigerBlazers
//
//  Created by Вячеслав on 8/7/25.
//

import SwiftUI
import CoreLocation

struct LocationPermissionView: View {
    @ObservedObject var locationService: LocationService
    @Binding var isPresented: Bool
    
    var body: some View {
        VStack(spacing: 32) {
            Spacer()
            
            // Icon
            Image(systemName: "location.circle.fill")
                .font(.system(size: 80))
                .foregroundColor(.vibrantGreen)
            
            // Title and Description
            VStack(spacing: 16) {
                Text("Enable Location Access")
                    .font(.system(size: 28, weight: .bold, design: .rounded))
                    .foregroundColor(.textPrimary)
                    .multilineTextAlignment(.center)
                
                Text("TigerBlazers uses your location to find nearby sports activities and help you plan outdoor adventures. This enhances your experience by showing relevant activities in your area.")
                    .font(.system(size: 16))
                    .foregroundColor(.textSecondary)
                    .multilineTextAlignment(.center)
                    .lineSpacing(4)
                    .padding(.horizontal, 20)
            }
            
            // Benefits
            VStack(spacing: 16) {
                PermissionBenefitRow(
                    icon: "location.magnifyingglass",
                    title: "Find Nearby Activities",
                    description: "Discover sports activities happening around you"
                )
                
                PermissionBenefitRow(
                    icon: "map",
                    title: "Smart Recommendations",
                    description: "Get personalized activity suggestions based on your location"
                )
                
                PermissionBenefitRow(
                    icon: "figure.run",
                    title: "Track Adventures",
                    description: "Log and share your outdoor experiences automatically"
                )
            }
            .padding(.horizontal, 20)
            
            Spacer()
            
            // Buttons
            VStack(spacing: 16) {
                Button {
                    locationService.requestLocationPermission()
                    isPresented = false
                } label: {
                    Text("Allow Location Access")
                        .font(.system(size: 18, weight: .semibold))
                        .foregroundColor(.white)
                        .frame(maxWidth: .infinity)
                        .frame(height: 56)
                        .background(LinearGradient.adventureGradient)
                        .cornerRadius(28)
                        .shadow(color: .vibrantGreen.opacity(0.3), radius: 8, x: 0, y: 4)
                }
                
                Button {
                    isPresented = false
                } label: {
                    Text("Skip for Now")
                        .font(.system(size: 16, weight: .medium))
                        .foregroundColor(.textSecondary)
                }
            }
            .padding(.horizontal, 20)
            .padding(.bottom, 40)
        }
        .background(Color.backgroundPrimary)
        .onChange(of: locationService.authorizationStatus) { status in
            if status == .authorizedWhenInUse || status == .authorizedAlways {
                isPresented = false
            }
        }
    }
}

struct PermissionBenefitRow: View {
    let icon: String
    let title: String
    let description: String
    
    var body: some View {
        HStack(spacing: 16) {
            Image(systemName: icon)
                .font(.system(size: 24))
                .foregroundColor(.vibrantGreen)
                .frame(width: 32)
            
            VStack(alignment: .leading, spacing: 4) {
                Text(title)
                    .font(.system(size: 16, weight: .semibold))
                    .foregroundColor(.textPrimary)
                
                Text(description)
                    .font(.system(size: 14))
                    .foregroundColor(.textSecondary)
                    .lineLimit(2)
            }
            
            Spacer()
        }
        .padding(.horizontal, 16)
        .padding(.vertical, 12)
        .background(Color.cardBackground)
        .cornerRadius(12)
    }
}

#Preview {
    LocationPermissionView(
        locationService: LocationService(),
        isPresented: .constant(true)
    )
}
