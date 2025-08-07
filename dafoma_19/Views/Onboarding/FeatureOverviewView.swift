//
//  FeatureOverviewView.swift
//  TigerBlazers
//
//  Created by Вячеслав on 8/7/25.
//

import SwiftUI

struct FeatureOverviewView: View {
    @Binding var showOnboarding: Bool
    @State private var currentPage = 0
    @State private var animateContent = false
    
    private let features = [
        OnboardingFeature(
            title: Strings.Onboarding.plannerFeatureTitle,
            description: Strings.Onboarding.plannerFeatureDescription,
            icon: "map.fill",
            color: Color.vibrantGreen,
            backgroundImage: "mountain.landscape"
        ),
        OnboardingFeature(
            title: Strings.Onboarding.hubFeatureTitle,
            description: Strings.Onboarding.hubFeatureDescription,
            icon: "figure.hiking",
            color: Color.brightYellow,
            backgroundImage: "figure.outdoor.cycle"
        ),
        OnboardingFeature(
            title: Strings.Onboarding.journalFeatureTitle,
            description: Strings.Onboarding.journalFeatureDescription,
            icon: "book.fill",
            color: Color.tigerRed,
            backgroundImage: "camera.fill"
        ),
        OnboardingFeature(
            title: Strings.Onboarding.buddyFeatureTitle,
            description: Strings.Onboarding.buddyFeatureDescription,
            icon: "person.2.fill",
            color: Color.goldenYellow,
            backgroundImage: "message.fill"
        )
    ]
    
    var body: some View {
        ZStack {
            Color.backgroundPrimary
                .ignoresSafeArea()
            
            VStack(spacing: 0) {
                // Header
                headerView
                
                // Feature Pages
                TabView(selection: $currentPage) {
                    ForEach(features.indices, id: \.self) { index in
                        FeaturePageView(
                            feature: features[index],
                            isCurrentPage: currentPage == index
                        )
                        .tag(index)
                    }
                }
                .tabViewStyle(PageTabViewStyle(indexDisplayMode: .never))
                .animation(.easeInOut(duration: 0.5), value: currentPage)
                
                // Bottom Controls
                bottomControlsView
            }
        }
        .onAppear {
            animateContent = true
        }
    }
    
    private var headerView: some View {
        HStack {
            Button {
                withAnimation(.easeInOut(duration: 0.3)) {
                    showOnboarding = false
                }
            } label: {
                Text(Strings.General.skip)
                    .font(.system(size: 16, weight: .medium))
                    .foregroundColor(.textSecondary)
            }
            
            Spacer()
            
            // Page Indicator
            HStack(spacing: 8) {
                ForEach(features.indices, id: \.self) { index in
                    Circle()
                        .fill(index == currentPage ? Color.tigerRed : Color.textSecondary.opacity(0.3))
                        .frame(width: 8, height: 8)
                        .scaleEffect(index == currentPage ? 1.2 : 1.0)
                        .animation(.easeInOut(duration: 0.3), value: currentPage)
                }
            }
            
            Spacer()
            
            Button {
                if currentPage < features.count - 1 {
                    withAnimation(.easeInOut(duration: 0.5)) {
                        currentPage += 1
                    }
                } else {
                    withAnimation(.easeInOut(duration: 0.3)) {
                        showOnboarding = false
                    }
                }
            } label: {
                Text(currentPage < features.count - 1 ? Strings.General.next : Strings.General.done)
                    .font(.system(size: 16, weight: .semibold))
                    .foregroundColor(.tigerRed)
            }
        }
        .padding(.horizontal, 24)
        .padding(.top, 16)
        .opacity(animateContent ? 1.0 : 0.0)
        .animation(.easeOut(duration: 0.8).delay(0.3), value: animateContent)
    }
    
    private var bottomControlsView: some View {
        VStack(spacing: 24) {
            // Main Action Button
            Button {
                if currentPage < features.count - 1 {
                    withAnimation(.easeInOut(duration: 0.5)) {
                        currentPage += 1
                    }
                } else {
                    withAnimation(.easeInOut(duration: 0.3)) {
                        showOnboarding = false
                    }
                }
            } label: {
                HStack {
                    Text(currentPage < features.count - 1 ? "Continue" : "Start Exploring")
                        .font(.system(size: 18, weight: .semibold))
                        .foregroundColor(.white)
                    
                    if currentPage < features.count - 1 {
                        Image(systemName: "arrow.right")
                            .font(.system(size: 16, weight: .semibold))
                            .foregroundColor(.white)
                    }
                }
                .frame(maxWidth: .infinity)
                .frame(height: 56)
                .background(
                    LinearGradient(
                        gradient: Gradient(colors: [features[currentPage].color, features[currentPage].color.opacity(0.8)]),
                        startPoint: .leading,
                        endPoint: .trailing
                    )
                )
                .cornerRadius(28)
                .shadow(color: features[currentPage].color.opacity(0.3), radius: 8, x: 0, y: 4)
            }
            .padding(.horizontal, 32)
            .scaleEffect(animateContent ? 1.0 : 0.9)
            .opacity(animateContent ? 1.0 : 0.0)
            .animation(.easeOut(duration: 0.8).delay(0.6), value: animateContent)
        }
        .padding(.bottom, 50)
    }
}

struct FeaturePageView: View {
    let feature: OnboardingFeature
    let isCurrentPage: Bool
    @State private var animateElements = false
    
    var body: some View {
        VStack(spacing: 40) {
            Spacer()
            
            // Feature Icon
            ZStack {
                Circle()
                    .fill(
                        LinearGradient(
                            gradient: Gradient(colors: [feature.color.opacity(0.2), feature.color.opacity(0.1)]),
                            startPoint: .topLeading,
                            endPoint: .bottomTrailing
                        )
                    )
                    .frame(width: 160, height: 160)
                    .overlay(
                        Circle()
                            .stroke(feature.color.opacity(0.3), lineWidth: 2)
                    )
                
                Image(systemName: feature.icon)
                    .font(.system(size: 60, weight: .bold))
                    .foregroundColor(feature.color)
            }
            .scaleEffect(isCurrentPage && animateElements ? 1.0 : 0.8)
            .opacity(isCurrentPage && animateElements ? 1.0 : 0.6)
            .animation(.spring(response: 0.8, dampingFraction: 0.6).delay(0.1), value: isCurrentPage)
            
            // Feature Content
            VStack(spacing: 20) {
                Text(feature.title)
                    .font(.system(size: 28, weight: .bold, design: .rounded))
                    .foregroundColor(.textPrimary)
                    .multilineTextAlignment(.center)
                
                Text(feature.description)
                    .font(.system(size: 17, weight: .regular))
                    .foregroundColor(.textSecondary)
                    .multilineTextAlignment(.center)
                    .lineLimit(nil)
                    .padding(.horizontal, 24)
            }
            .opacity(isCurrentPage && animateElements ? 1.0 : 0.0)
            .offset(y: isCurrentPage && animateElements ? 0 : 20)
            .animation(.easeOut(duration: 0.8).delay(0.3), value: isCurrentPage)
            
            Spacer()
        }
        .padding(.horizontal, 32)
        .onAppear {
            if isCurrentPage {
                animateElements = true
            }
        }
        .onChange(of: isCurrentPage) { newValue in
            if newValue {
                withAnimation {
                    animateElements = true
                }
            } else {
                animateElements = false
            }
        }
    }
}

struct OnboardingFeature {
    let title: String
    let description: String
    let icon: String
    let color: Color
    let backgroundImage: String
}

#Preview {
    FeatureOverviewView(showOnboarding: .constant(true))
}