//
//  OnboardingView.swift
//  thrive-update
//
//  Created by Tina Jiang on 10/18/25.
//

import SwiftUI

struct OnboardingView: View {
    @State private var currentPage = 0
    @State private var selectedGoals: Set<String> = []
    let onCompleted: () -> Void
    
    let onboardingPages = [
        OnboardingPage(
            title: "Welcome to Thrive",
            subtitle: "Making health fun",
            description: "Turn your daily health habits into a joyful experience through gamification",
            illustration: "heart", // This should use heart.png from Assets
            color: ThriveTheme.primaryRed
        ),
        OnboardingPage(
            title: "Science-backed wellness",
            subtitle: "Based on AHA's Life's Essential 8",
            description: "Covering physical activity, diet, sleep, weight, blood pressure, cholesterol, blood sugar, and mental well-being",
            illustration: "brain.head.profile",
            color: ThriveTheme.deepBlue
        ),
        OnboardingPage(
            title: "Your AI wellness companion",
            subtitle: "Personalized guidance and insights",
            description: "Smart analysis of your health data with tailored recommendations and motivation",
            illustration: "sparkles",
            color: ThriveTheme.softPink
        )
    ]
    
    var body: some View {
        ZStack {
            ThriveTheme.backgroundGradient
                .ignoresSafeArea()
            
            if currentPage < onboardingPages.count {
                OnboardingPageView(
                    page: onboardingPages[currentPage],
                    isLastPage: currentPage == onboardingPages.count - 1
                )
            } else {
                GoalSelectionView(selectedGoals: $selectedGoals, onCompleted: onCompleted)
            }
            
            VStack {
                Spacer()
                
                // Page indicators
                if currentPage < onboardingPages.count {
                    HStack(spacing: 8) {
                        ForEach(0..<onboardingPages.count, id: \.self) { index in
                            Circle()
                                .fill(index == currentPage ? ThriveTheme.primaryRed : Color.gray.opacity(0.3))
                                .frame(width: 8, height: 8)
                        }
                    }
                    .padding(.bottom, 20)
                }
                
                // Bottom buttons
                HStack {
                    if currentPage > 0 {
                        Button("Back") {
                            withAnimation(.easeInOut(duration: 0.3)) {
                                currentPage -= 1
                            }
                        }
                        .foregroundColor(ThriveTheme.textSecondary)
                    }
                    
                    Spacer()
                    
                    Button(currentPage < onboardingPages.count ? "Continue" : "Start Your Thrive Journey") {
                        if currentPage < onboardingPages.count {
                            withAnimation(.easeInOut(duration: 0.3)) {
                                currentPage += 1
                            }
                        } else {
                            // Complete onboarding
                            onCompleted()
                        }
                    }
                    .font(.headline)
                    .foregroundColor(.white)
                    .padding(.horizontal, 32)
                    .padding(.vertical, 12)
                    .background(ThriveTheme.primaryGradient)
                    .cornerRadius(25)
                }
                .padding(.horizontal, 24)
                .padding(.bottom, 40)
            }
        }
    }
}

struct OnboardingPage {
    let title: String
    let subtitle: String
    let description: String
    let illustration: String
    let color: Color
}

struct OnboardingPageView: View {
    let page: OnboardingPage
    let isLastPage: Bool
    
    var body: some View {
        VStack(spacing: 40) {
            Spacer()
            
            // Illustration
            ZStack {
                Circle()
                    .fill(page.color.opacity(0.1))
                    .frame(width: 200, height: 200)
                
                // Use heart.png for the first page, system icons for others
                if page.illustration == "heart" {
                    Image("heart") // This will use heart.png from Assets
                        .resizable()
                        .aspectRatio(contentMode: .fit)
                        .frame(width: 120, height: 120)
                } else {
                    Image(systemName: page.illustration)
                        .font(.system(size: 80))
                        .foregroundColor(page.color)
                }
            }
            
            VStack(spacing: 16) {
                Text(page.title)
                    .font(.largeTitle)
                    .fontWeight(.bold)
                    .foregroundColor(ThriveTheme.textPrimary)
                    .multilineTextAlignment(.center)
                
                Text(page.subtitle)
                    .font(.title2)
                    .fontWeight(.medium)
                    .foregroundColor(page.color)
                    .multilineTextAlignment(.center)
                
                Text(page.description)
                    .font(.body)
                    .foregroundColor(ThriveTheme.textSecondary)
                    .multilineTextAlignment(.center)
                    .padding(.horizontal, 32)
            }
            
            Spacer()
        }
        .padding(.horizontal, 24)
    }
}

struct GoalSelectionView: View {
    @Binding var selectedGoals: Set<String>
    let onCompleted: () -> Void
    
    let goals = [
        ("Move more", "figure.walk", ThriveTheme.primaryRed),
        ("Sleep better", "moon.fill", ThriveTheme.deepBlue),
        ("Eat well", "leaf.fill", ThriveTheme.deepBlue),
        ("De-stress", "brain.head.profile", ThriveTheme.softPink)
    ]
    
    var body: some View {
        VStack(spacing: 40) {
            Spacer()
            
            VStack(spacing: 16) {
                Text("What would you like to focus on?")
                    .font(.largeTitle)
                    .fontWeight(.bold)
                    .foregroundColor(ThriveTheme.textPrimary)
                    .multilineTextAlignment(.center)
                
                Text("Choose your health priorities and we'll customize your experience")
                    .font(.body)
                    .foregroundColor(ThriveTheme.textSecondary)
                    .multilineTextAlignment(.center)
                    .padding(.horizontal, 32)
            }
            
            LazyVGrid(columns: Array(repeating: GridItem(.flexible()), count: 2), spacing: 16) {
                ForEach(goals, id: \.0) { goal in
                    GoalCard(
                        title: goal.0,
                        icon: goal.1,
                        color: goal.2,
                        isSelected: selectedGoals.contains(goal.0)
                    ) {
                        if selectedGoals.contains(goal.0) {
                            selectedGoals.remove(goal.0)
                        } else {
                            selectedGoals.insert(goal.0)
                        }
                    }
                }
            }
            .padding(.horizontal, 24)
            
            Spacer()
        }
    }
}

struct GoalCard: View {
    let title: String
    let icon: String
    let color: Color
    let isSelected: Bool
    let onTap: () -> Void
    
    var body: some View {
        Button(action: onTap) {
            VStack(spacing: 12) {
                ZStack {
                    Circle()
                        .fill(isSelected ? color : color.opacity(0.1))
                        .frame(width: 60, height: 60)
                    
                    Image(systemName: icon)
                        .font(.title2)
                        .foregroundColor(isSelected ? .white : color)
                }
                
                Text(title)
                    .font(.headline)
                    .foregroundColor(ThriveTheme.textPrimary)
            }
            .padding(20)
            .background(
                RoundedRectangle(cornerRadius: 16)
                    .fill(isSelected ? color.opacity(0.1) : ThriveTheme.cardBackground)
                    .overlay(
                        RoundedRectangle(cornerRadius: 16)
                            .stroke(isSelected ? color : Color.clear, lineWidth: 2)
                    )
            )
        }
        .buttonStyle(PlainButtonStyle())
    }
}

#Preview {
    OnboardingView(onCompleted: {})
}
