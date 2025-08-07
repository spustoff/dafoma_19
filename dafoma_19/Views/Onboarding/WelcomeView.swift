//
//  WelcomeView.swift
//  TigerBlazers
//
//  Created by Вячеслав on 8/7/25.
//

import SwiftUI

struct WelcomeView: View {
    @Binding var showOnboarding: Bool
    @State private var currentPage = 0
    @State private var animateElements = false
    
    var body: some View {
        ZStack {
            // Background gradient
            LinearGradient.tigerGradient
                .ignoresSafeArea()
            
            VStack(spacing: 0) {
                Spacer()
                
                // App Logo and Title
                VStack(spacing: 24) {
                    // Logo
                    ZStack {
                        Circle()
                            .fill(Color.white.opacity(0.2))
                            .frame(width: 120, height: 120)
                        
                        Image(systemName: "mountain.2.fill")
                            .font(.system(size: 50, weight: .bold))
                            .foregroundColor(.white)
                    }
                    .scaleEffect(animateElements ? 1.0 : 0.8)
                    .animation(.easeOut(duration: 0.8).delay(0.2), value: animateElements)
                    
                    // App Title
                    VStack(spacing: 8) {
                        Text(Strings.Onboarding.welcomeTitle)
                            .font(.system(size: 32, weight: .bold, design: .rounded))
                            .foregroundColor(.white)
                            .multilineTextAlignment(.center)
                        
                        Text(Strings.Onboarding.welcomeSubtitle)
                            .font(.system(size: 18, weight: .medium))
                            .foregroundColor(.white.opacity(0.9))
                            .multilineTextAlignment(.center)
                            .padding(.horizontal, 32)
                    }
                    .opacity(animateElements ? 1.0 : 0.0)
                    .offset(y: animateElements ? 0 : 20)
                    .animation(.easeOut(duration: 0.8).delay(0.5), value: animateElements)
                }
                
                Spacer()
                
                // Features Preview
                VStack(spacing: 20) {
                    HStack(spacing: 16) {
                        FeaturePreviewCard(
                            icon: "map.fill",
                            title: "Plan",
                            color: .vibrantGreen
                        )
                        
                        FeaturePreviewCard(
                            icon: "figure.hiking",
                            title: "Explore",
                            color: .brightYellow
                        )
                        
                        FeaturePreviewCard(
                            icon: "heart.fill",
                            title: "Share",
                            color: .alertRed
                        )
                    }
                    .opacity(animateElements ? 1.0 : 0.0)
                    .offset(y: animateElements ? 0 : 30)
                    .animation(.easeOut(duration: 0.8).delay(0.8), value: animateElements)
                }
                
                Spacer()
                
                // Get Started Button
                VStack(spacing: 16) {
                    Button {
                        withAnimation(.easeInOut(duration: 0.3)) {
                            showOnboarding = false
                        }
                    } label: {
                        HStack {
                            Text(Strings.General.getStarted)
                                .font(.system(size: 18, weight: .semibold))
                                .foregroundColor(.tigerRed)
                            
                            Image(systemName: "arrow.right")
                                .font(.system(size: 16, weight: .semibold))
                                .foregroundColor(.tigerRed)
                        }
                        .frame(maxWidth: .infinity)
                        .frame(height: 56)
                        .background(Color.white)
                        .cornerRadius(28)
                        .shadow(color: .black.opacity(0.1), radius: 8, x: 0, y: 4)
                    }
                    .padding(.horizontal, 32)
                    .scaleEffect(animateElements ? 1.0 : 0.9)
                    .opacity(animateElements ? 1.0 : 0.0)
                    .animation(.easeOut(duration: 0.8).delay(1.1), value: animateElements)
                    
                    // Skip button
                    Button {
                        withAnimation(.easeInOut(duration: 0.3)) {
                            showOnboarding = false
                        }
                    } label: {
                        Text("Learn More")
                            .font(.system(size: 16, weight: .medium))
                            .foregroundColor(.white.opacity(0.8))
                    }
                    .opacity(animateElements ? 1.0 : 0.0)
                    .animation(.easeOut(duration: 0.8).delay(1.4), value: animateElements)
                }
                .padding(.bottom, 50)
            }
        }
        .onAppear {
            animateElements = true
        }
    }
}

struct FeaturePreviewCard: View {
    let icon: String
    let title: String
    let color: Color
    
    var body: some View {
        VStack(spacing: 8) {
            ZStack {
                Circle()
                    .fill(color.opacity(0.2))
                    .frame(width: 60, height: 60)
                
                Image(systemName: icon)
                    .font(.system(size: 24, weight: .semibold))
                    .foregroundColor(color)
            }
            
            Text(title)
                .font(.system(size: 14, weight: .medium))
                .foregroundColor(.white)
        }
        .frame(maxWidth: .infinity)
        .padding(.vertical, 20)
        .background(Color.white.opacity(0.1))
        .cornerRadius(16)
        .overlay(
            RoundedRectangle(cornerRadius: 16)
                .stroke(Color.white.opacity(0.2), lineWidth: 1)
        )
    }
}

#Preview {
    WelcomeView(showOnboarding: .constant(true))
}