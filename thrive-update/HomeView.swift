//
//  HomeView.swift
//  thrive-update
//
//  Created by Tina Jiang on 10/18/25.
//

import SwiftUI

struct HomeView: View {
    @State private var dailyProgress: Double = 0.65
    @State private var aiMessage = "How are you feeling today?"
    
    let healthMissions = [
        HealthMission(title: "Move", icon: "figure.walk", progress: 0.8, color: ThriveTheme.primaryRed),
        HealthMission(title: "Eat", icon: "leaf.fill", progress: 0.6, color: ThriveTheme.deepBlue),
        HealthMission(title: "Sleep", icon: "moon.fill", progress: 0.9, color: ThriveTheme.deepBlue),
        HealthMission(title: "Mind", icon: "brain.head.profile", progress: 0.4, color: ThriveTheme.softPink),
        HealthMission(title: "Weight", icon: "scalemass.fill", progress: 0.7, color: ThriveTheme.softPink),
        HealthMission(title: "Blood Pressure", icon: "heart.fill", progress: 0.5, color: ThriveTheme.primaryRed),
        HealthMission(title: "Sugar", icon: "drop.fill", progress: 0.3, color: ThriveTheme.lightBlue),
        HealthMission(title: "Cholesterol", icon: "waveform.path.ecg", progress: 0.6, color: ThriveTheme.deepBlue)
    ]
    
    var body: some View {
        NavigationView {
            ZStack {
                ThriveTheme.backgroundGradient
                    .ignoresSafeArea()
                
                ScrollView {
                    VStack(spacing: 24) {
                        // Header with AI assistant
                        HeaderView(aiMessage: $aiMessage)
                        
                        // Progress circle
                        ProgressCircleView(progress: dailyProgress)
                        
                        // Health missions grid
                        HealthMissionsGridView(missions: healthMissions)
                        
                        // Today's challenges
                        TodayChallengesView()
                    }
                    .padding(.horizontal, 16)
                    .padding(.top, 8)
                }
            }
            .navigationBarHidden(true)
        }
    }
}

struct HeaderView: View {
    @Binding var aiMessage: String
    
    var body: some View {
        HStack {
            VStack(alignment: .leading, spacing: 4) {
                Text("Good morning!")
                    .font(.title2)
                    .fontWeight(.bold)
                    .foregroundColor(ThriveTheme.textPrimary)
                
                Text("Ready to start your health journey today?")
                    .font(.subheadline)
                    .foregroundColor(ThriveTheme.textSecondary)
            }
            
            Spacer()
            
            // AI assistant bubble
            Button(action: {
                // AI conversation logic
            }) {
                VStack(spacing: 4) {
                    ZStack {
                        Circle()
                            .fill(ThriveTheme.primaryGradient)
                            .frame(width: 50, height: 50)
                        
                        Image(systemName: "sparkles")
                            .font(.title3)
                            .foregroundColor(.white)
                    }
                    
                    Text("AI Assistant")
                        .font(.caption2)
                        .foregroundColor(ThriveTheme.textSecondary)
                }
            }
        }
        .padding(.horizontal, 4)
    }
}

struct ProgressCircleView: View {
    let progress: Double
    
    var body: some View {
        VStack(spacing: 16) {
            Text("Today's Progress")
                .font(.headline)
                .foregroundColor(ThriveTheme.textPrimary)
            
            ZStack {
                // Background circle
                Circle()
                    .stroke(Color.gray.opacity(0.2), lineWidth: 12)
                    .frame(width: 150, height: 150)
                
                // Progress circle
                Circle()
                    .trim(from: 0, to: progress)
                    .stroke(
                        ThriveTheme.primaryGradient,
                        style: StrokeStyle(lineWidth: 12, lineCap: .round)
                    )
                    .frame(width: 150, height: 150)
                    .rotationEffect(.degrees(-90))
                    .animation(.easeInOut(duration: 1.0), value: progress)
                
                // Center text
                VStack(spacing: 4) {
                    Text("\(Int(progress * 100))%")
                        .font(.title)
                        .fontWeight(.bold)
                        .foregroundColor(ThriveTheme.textPrimary)
                    
                    Text("Complete")
                        .font(.caption)
                        .foregroundColor(ThriveTheme.textSecondary)
                }
            }
            
            Text("Keep it up!")
                .font(.subheadline)
                .foregroundColor(ThriveTheme.textSecondary)
        }
        .padding(24)
        .background(
            RoundedRectangle(cornerRadius: 20)
                .fill(ThriveTheme.cardBackground)
                .shadow(color: Color.black.opacity(0.05), radius: 10, x: 0, y: 5)
        )
    }
}

struct HealthMission {
    let title: String
    let icon: String
    let progress: Double
    let color: Color
}

struct HealthMissionsGridView: View {
    let missions: [HealthMission]
    
    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            Text("Your Missions")
                .font(.title2)
                .fontWeight(.bold)
                .foregroundColor(ThriveTheme.textPrimary)
                .padding(.horizontal, 4)
            
            LazyVGrid(columns: Array(repeating: GridItem(.flexible()), count: 2), spacing: 12) {
                ForEach(Array(missions.enumerated()), id: \.offset) { index, mission in
                    HealthMissionCard(mission: mission)
                }
            }
        }
    }
}

struct HealthMissionCard: View {
    let mission: HealthMission
    
    var body: some View {
        VStack(spacing: 12) {
            HStack {
                ZStack {
                    Circle()
                        .fill(mission.color.opacity(0.2))
                        .frame(width: 40, height: 40)
                    
                    Image(systemName: mission.icon)
                        .font(.title3)
                        .foregroundColor(mission.color)
                }
                
                Spacer()
                
                Text("\(Int(mission.progress * 100))%")
                    .font(.caption)
                    .fontWeight(.medium)
                    .foregroundColor(mission.color)
            }
            
            VStack(alignment: .leading, spacing: 4) {
                Text(mission.title)
                    .font(.headline)
                    .fontWeight(.medium)
                    .foregroundColor(ThriveTheme.textPrimary)
                
                // Progress bar
                ProgressView(value: mission.progress)
                    .progressViewStyle(LinearProgressViewStyle(tint: mission.color))
                    .scaleEffect(y: 2)
            }
            
            Spacer()
        }
        .padding(16)
        .background(
            RoundedRectangle(cornerRadius: 16)
                .fill(ThriveTheme.cardBackground)
                .shadow(color: Color.black.opacity(0.05), radius: 8, x: 0, y: 4)
        )
        .onTapGesture {
            // Navigate to detailed mission page
        }
    }
}

struct TodayChallengesView: View {
    let challenges = [
        "Complete 10-minute morning stretch",
        "Log today's meals",
        "Do 5-minute meditation",
        "Reach 8,000 steps goal"
    ]
    
    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            Text("Today's Challenges")
                .font(.title2)
                .fontWeight(.bold)
                .foregroundColor(ThriveTheme.textPrimary)
                .padding(.horizontal, 4)
            
            VStack(spacing: 12) {
                ForEach(challenges, id: \.self) { challenge in
                    HStack {
                        Image(systemName: "checkmark.circle")
                            .font(.title3)
                            .foregroundColor(ThriveTheme.primaryRed)
                        
                        Text(challenge)
                            .font(.body)
                            .foregroundColor(ThriveTheme.textPrimary)
                        
                        Spacer()
                        
                        Image(systemName: "arrow.right")
                            .font(.caption)
                            .foregroundColor(ThriveTheme.textSecondary)
                    }
                    .padding(16)
                    .background(
                        RoundedRectangle(cornerRadius: 12)
                            .fill(ThriveTheme.cardBackground)
                    )
                }
            }
        }
    }
}

#Preview {
    HomeView()
}
