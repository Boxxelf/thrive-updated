//
//  ProfileView.swift
//  thrive-update
//
//  Created by Tina Jiang on 10/18/25.
//

import SwiftUI

struct ProfileView: View {
    @State private var showingSettings = false
    
    var body: some View {
        NavigationView {
            ZStack {
                ThriveTheme.backgroundGradient
                    .ignoresSafeArea()
                
                ScrollView {
                    VStack(spacing: 24) {
                        // User profile header
                        UserProfileHeader()
                        
                        // Statistics section
                        StatsSection()
                        
                        // Achievements display
                        AchievementsSection()
                        
                        // Settings options
                        SettingsSection(showingSettings: $showingSettings)
                    }
                    .padding(.horizontal, 16)
                    .padding(.top, 8)
                }
            }
            .navigationBarHidden(true)
        }
        .sheet(isPresented: $showingSettings) {
            SettingsView()
        }
    }
}

struct UserProfileHeader: View {
    var body: some View {
        VStack(spacing: 20) {
            // Avatar and basic info
            VStack(spacing: 16) {
                // Avatar
                ZStack {
                    Circle()
                        .fill(ThriveTheme.primaryGradient)
                        .frame(width: 100, height: 100)
                    
                    Image(systemName: "person.fill")
                        .font(.system(size: 40))
                        .foregroundColor(.white)
                }
                
                VStack(spacing: 8) {
                    Text("Health Champion")
                        .font(.title2)
                        .fontWeight(.bold)
                        .foregroundColor(ThriveTheme.textPrimary)
                    
                    Text("Joined Thrive 30 days ago")
                        .font(.subheadline)
                        .foregroundColor(ThriveTheme.textSecondary)
                    
                    // Level badges
                    HStack(spacing: 8) {
                        ZStack {
                            RoundedRectangle(cornerRadius: 12)
                                .fill(ThriveTheme.softPink.opacity(0.2))
                                .frame(width: 60, height: 30)
                            
                            Text("Lv.5")
                                .font(.caption)
                                .fontWeight(.bold)
                                .foregroundColor(ThriveTheme.softPink)
                        }
                        
                        ZStack {
                            RoundedRectangle(cornerRadius: 12)
                                .fill(ThriveTheme.primaryRed.opacity(0.2))
                                .frame(width: 80, height: 30)
                            
                            Text("2,450 XP")
                                .font(.caption)
                                .fontWeight(.bold)
                                .foregroundColor(ThriveTheme.primaryRed)
                        }
                    }
                }
            }
            
            // Health goals progress
            HealthGoalsProgress()
        }
        .padding(24)
        .background(
            RoundedRectangle(cornerRadius: 20)
                .fill(ThriveTheme.cardBackground)
                .shadow(color: Color.black.opacity(0.05), radius: 10, x: 0, y: 5)
        )
    }
}

struct HealthGoalsProgress: View {
    let goals = [
        HealthGoal(title: "Exercise", target: 5, current: 4, unit: "times/week", color: ThriveTheme.primaryRed),
        HealthGoal(title: "Sleep", target: 8, current: 7.5, unit: "hours", color: ThriveTheme.deepBlue),
        HealthGoal(title: "Hydration", target: 8, current: 6, unit: "glasses/day", color: ThriveTheme.lightBlue),
        HealthGoal(title: "Meditation", target: 7, current: 5, unit: "times/week", color: ThriveTheme.softPink)
    ]
    
    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            Text("Weekly Goals Progress")
                .font(.headline)
                .fontWeight(.bold)
                .foregroundColor(ThriveTheme.textPrimary)
            
            LazyVGrid(columns: Array(repeating: GridItem(.flexible()), count: 2), spacing: 12) {
                ForEach(goals) { goal in
                    GoalProgressCard(goal: goal)
                }
            }
        }
    }
}

struct HealthGoal: Identifiable {
    let id = UUID()
    let title: String
    let target: Double
    let current: Double
    let unit: String
    let color: Color
}

struct GoalProgressCard: View {
    let goal: HealthGoal
    
    var progress: Double {
        goal.current / goal.target
    }
    
    var body: some View {
        VStack(spacing: 8) {
            HStack {
                Text(goal.title)
                    .font(.caption)
                    .fontWeight(.medium)
                    .foregroundColor(ThriveTheme.textPrimary)
                
                Spacer()
                
                Text("\(Int(goal.current))/\(Int(goal.target))")
                    .font(.caption)
                    .fontWeight(.bold)
                    .foregroundColor(goal.color)
            }
            
            ProgressView(value: progress)
                .progressViewStyle(LinearProgressViewStyle(tint: goal.color))
                .scaleEffect(y: 2)
            
            Text(goal.unit)
                .font(.caption2)
                .foregroundColor(ThriveTheme.textSecondary)
        }
        .padding(12)
        .background(
            RoundedRectangle(cornerRadius: 12)
                .fill(ThriveTheme.backgroundColor)
        )
    }
}

struct StatsSection: View {
    let stats = [
        StatItem(title: "Streak Days", value: "30", icon: "flame.fill", color: ThriveTheme.primaryRed),
        StatItem(title: "Tasks Completed", value: "156", icon: "checkmark.circle.fill", color: ThriveTheme.lightBlue),
        StatItem(title: "Achievements", value: "12", icon: "trophy.fill", color: ThriveTheme.softPink),
        StatItem(title: "Community Rank", value: "#3", icon: "person.3.fill", color: ThriveTheme.deepBlue)
    ]
    
    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            Text("Statistics")
                .font(.title2)
                .fontWeight(.bold)
                .foregroundColor(ThriveTheme.textPrimary)
                .padding(.horizontal, 4)
            
            LazyVGrid(columns: Array(repeating: GridItem(.flexible()), count: 2), spacing: 12) {
                ForEach(stats) { stat in
                    StatCard(stat: stat)
                }
            }
        }
    }
}

struct StatItem: Identifiable {
    let id = UUID()
    let title: String
    let value: String
    let icon: String
    let color: Color
}

struct StatCard: View {
    let stat: StatItem
    
    var body: some View {
        VStack(spacing: 12) {
            ZStack {
                Circle()
                    .fill(stat.color.opacity(0.1))
                    .frame(width: 50, height: 50)
                
                Image(systemName: stat.icon)
                    .font(.title2)
                    .foregroundColor(stat.color)
            }
            
            VStack(spacing: 4) {
                Text(stat.value)
                    .font(.title2)
                    .fontWeight(.bold)
                    .foregroundColor(ThriveTheme.textPrimary)
                
                Text(stat.title)
                    .font(.caption)
                    .foregroundColor(ThriveTheme.textSecondary)
                    .multilineTextAlignment(.center)
            }
        }
        .padding(16)
        .background(
            RoundedRectangle(cornerRadius: 16)
                .fill(ThriveTheme.cardBackground)
                .shadow(color: Color.black.opacity(0.05), radius: 8, x: 0, y: 4)
        )
    }
}

struct AchievementsSection: View {
    let achievements = [
            Achievement(title: "Early Bird", description: "Wake up early for 7 days", icon: "sun.max.fill", color: ThriveTheme.softPink, isUnlocked: true),
        Achievement(title: "Fitness Pro", description: "Complete 100 workouts", icon: "figure.run", color: ThriveTheme.primaryRed, isUnlocked: true),
        Achievement(title: "Meditation Master", description: "Meditate for 30 days", icon: "brain.head.profile", color: ThriveTheme.deepBlue, isUnlocked: true),
        Achievement(title: "Health Expert", description: "Complete all missions", icon: "heart.fill", color: ThriveTheme.softPink, isUnlocked: false),
        Achievement(title: "Social Butterfly", description: "Invite 5 friends", icon: "person.3.fill", color: ThriveTheme.lightBlue, isUnlocked: false),
        Achievement(title: "Game Master", description: "Earn 1000 XP", icon: "gamecontroller.fill", color: ThriveTheme.primaryRed, isUnlocked: false)
    ]
    
    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            Text("Achievement Badges")
                .font(.title2)
                .fontWeight(.bold)
                .foregroundColor(ThriveTheme.textPrimary)
                .padding(.horizontal, 4)
            
            ScrollView(.horizontal, showsIndicators: false) {
                HStack(spacing: 12) {
                    ForEach(achievements) { achievement in
                        AchievementBadge(achievement: achievement)
                    }
                }
                .padding(.horizontal, 4)
            }
        }
    }
}

struct AchievementBadge: View {
    let achievement: Achievement
    
    var body: some View {
        VStack(spacing: 8) {
            ZStack {
                Circle()
                    .fill(achievement.isUnlocked ? achievement.color.opacity(0.2) : Color.gray.opacity(0.2))
                    .frame(width: 60, height: 60)
                
                Image(systemName: achievement.icon)
                    .font(.title2)
                    .foregroundColor(achievement.isUnlocked ? achievement.color : Color.gray)
            }
            
            VStack(spacing: 2) {
                Text(achievement.title)
                    .font(.caption)
                    .fontWeight(.medium)
                    .foregroundColor(achievement.isUnlocked ? ThriveTheme.textPrimary : Color.gray)
                    .multilineTextAlignment(.center)
                
                Text(achievement.description)
                    .font(.caption2)
                    .foregroundColor(achievement.isUnlocked ? ThriveTheme.textSecondary : Color.gray)
                    .multilineTextAlignment(.center)
            }
        }
        .frame(width: 100)
        .padding(12)
        .background(
            RoundedRectangle(cornerRadius: 12)
                .fill(achievement.isUnlocked ? ThriveTheme.cardBackground : Color.gray.opacity(0.1))
        )
    }
}

struct SettingsSection: View {
    @Binding var showingSettings: Bool
    
    let settingsItems = [
        SettingsItem(title: "Settings", icon: "gearshape.fill", color: ThriveTheme.textSecondary),
        SettingsItem(title: "Help & Support", icon: "questionmark.circle.fill", color: ThriveTheme.deepBlue),
        SettingsItem(title: "About", icon: "info.circle.fill", color: ThriveTheme.lightBlue),
        SettingsItem(title: "Privacy Policy", icon: "lock.fill", color: ThriveTheme.softPink)
    ]
    
    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            Text("More")
                .font(.title2)
                .fontWeight(.bold)
                .foregroundColor(ThriveTheme.textPrimary)
                .padding(.horizontal, 4)
            
            LazyVStack(spacing: 8) {
                ForEach(settingsItems) { item in
                    SettingsRow(item: item) {
                        if item.title == "Settings" {
                            showingSettings = true
                        }
                    }
                }
            }
        }
    }
}

struct SettingsItem: Identifiable {
    let id = UUID()
    let title: String
    let icon: String
    let color: Color
}

struct SettingsRow: View {
    let item: SettingsItem
    let onTap: () -> Void
    
    var body: some View {
        Button(action: onTap) {
            HStack(spacing: 16) {
                ZStack {
                    Circle()
                        .fill(item.color.opacity(0.1))
                        .frame(width: 40, height: 40)
                    
                    Image(systemName: item.icon)
                        .font(.title3)
                        .foregroundColor(item.color)
                }
                
                Text(item.title)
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
        .buttonStyle(PlainButtonStyle())
    }
}

struct SettingsView: View {
    @Environment(\.presentationMode) var presentationMode
    
    var body: some View {
        NavigationView {
            ZStack {
                ThriveTheme.backgroundGradient
                    .ignoresSafeArea()
                
                VStack(spacing: 24) {
                    Text("Settings")
                        .font(.title)
                        .fontWeight(.bold)
                        .foregroundColor(ThriveTheme.textPrimary)
                    
                    Text("App settings options will be here")
                        .font(.body)
                        .foregroundColor(ThriveTheme.textSecondary)
                        .multilineTextAlignment(.center)
                    
                    Spacer()
                }
                .padding(.horizontal, 24)
                .padding(.top, 40)
            }
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .navigationBarLeading) {
                    Button("Close") {
                        presentationMode.wrappedValue.dismiss()
                    }
                }
            }
        }
    }
}

#Preview {
    ProfileView()
}
