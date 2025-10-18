//
//  CommunityView.swift
//  thrive-update
//
//  Created by Tina Jiang on 10/18/25.
//

import SwiftUI

struct CommunityView: View {
    @State private var selectedTab = 0
    
    var body: some View {
        NavigationView {
            ZStack {
                ThriveTheme.backgroundGradient
                    .ignoresSafeArea()
                
                VStack(spacing: 0) {
                    // Tab selector
                    TabSelector(selectedTab: $selectedTab)
                    
                    // Content area
                    TabView(selection: $selectedTab) {
                        // Challenges tab
                        ChallengesTabView()
                            .tag(0)
                        
                        // Leaderboard tab
                        LeaderboardTabView()
                            .tag(1)
                        
                        // Move Circles tab
                        MoveCirclesTabView()
                            .tag(2)
                    }
                    .tabViewStyle(PageTabViewStyle(indexDisplayMode: .never))
                }
            }
            .navigationBarHidden(true)
        }
    }
}

struct TabSelector: View {
    @Binding var selectedTab: Int
    
    let tabs = ["Challenges", "Leaderboard", "Circles"]
    
    var body: some View {
        HStack(spacing: 0) {
            ForEach(0..<tabs.count, id: \.self) { index in
                Button(action: {
                    withAnimation(.easeInOut(duration: 0.3)) {
                        selectedTab = index
                    }
                }) {
                    VStack(spacing: 8) {
                        Text(tabs[index])
                            .font(.headline)
                            .fontWeight(selectedTab == index ? .bold : .medium)
                            .foregroundColor(selectedTab == index ? ThriveTheme.primaryRed : ThriveTheme.textSecondary)
                        
                        Rectangle()
                            .fill(selectedTab == index ? ThriveTheme.primaryRed : Color.clear)
                            .frame(height: 3)
                            .cornerRadius(1.5)
                    }
                }
                .frame(maxWidth: .infinity)
            }
        }
        .padding(.horizontal, 16)
        .padding(.top, 8)
        .background(ThriveTheme.backgroundColor)
    }
}

struct ChallengesTabView: View {
    let challenges = [
        CommunityChallenge(
            title: "Stretch Challenge",
            description: "Complete morning stretches for 7 days",
            participants: 1247,
            difficulty: "Easy",
            color: ThriveTheme.lightBlue,
            icon: "figure.strengthtraining.traditional"
        ),
        CommunityChallenge(
            title: "Mindful Monday",
            description: "10-minute meditation every Monday",
            participants: 892,
            difficulty: "Medium",
            color: ThriveTheme.deepBlue,
            icon: "brain.head.profile"
        ),
        CommunityChallenge(
            title: "Walking Marathon",
            description: "Complete 100,000 steps this month",
            participants: 2156,
            difficulty: "Hard",
            color: ThriveTheme.primaryRed,
            icon: "figure.walk"
        )
    ]
    
    var body: some View {
        ScrollView {
            VStack(spacing: 24) {
                // Today's challenge
                TodayChallengeCard()
                
                // Challenges list
                VStack(alignment: .leading, spacing: 16) {
                    Text("Popular Challenges")
                        .font(.title2)
                        .fontWeight(.bold)
                        .foregroundColor(ThriveTheme.textPrimary)
                        .padding(.horizontal, 4)
                    
                    LazyVStack(spacing: 12) {
                        ForEach(challenges) { challenge in
                            ChallengeCard(challenge: challenge)
                        }
                    }
                }
            }
            .padding(.horizontal, 16)
            .padding(.top, 16)
        }
    }
}

struct CommunityChallenge: Identifiable {
    let id = UUID()
    let title: String
    let description: String
    let participants: Int
    let difficulty: String
    let color: Color
    let icon: String
}

struct TodayChallengeCard: View {
    var body: some View {
        VStack(spacing: 16) {
            HStack {
                VStack(alignment: .leading, spacing: 4) {
                    Text("Today's Challenge")
                        .font(.headline)
                        .fontWeight(.bold)
                        .foregroundColor(ThriveTheme.textPrimary)
                    
                    Text("Complete challenges with the community")
                        .font(.subheadline)
                        .foregroundColor(ThriveTheme.textSecondary)
                }
                
                Spacer()
                
                Image(systemName: "trophy.fill")
                    .font(.title)
                    .foregroundColor(ThriveTheme.softPink)
            }
            
            HStack {
                VStack(alignment: .leading, spacing: 8) {
                    Text("Complete 10-minute morning stretch")
                        .font(.title3)
                        .fontWeight(.medium)
                        .foregroundColor(ThriveTheme.textPrimary)
                    
                    HStack {
                        Image(systemName: "person.3.fill")
                            .font(.caption)
                            .foregroundColor(ThriveTheme.textSecondary)
                        
                        Text("1,247 participants")
                            .font(.caption)
                            .foregroundColor(ThriveTheme.textSecondary)
                    }
                }
                
                Spacer()
                
                Button("Join") {
                    // Join challenge logic
                }
                .font(.headline)
                .foregroundColor(.white)
                .padding(.horizontal, 24)
                .padding(.vertical, 12)
                .background(ThriveTheme.lightBlue)
                .cornerRadius(20)
            }
        }
        .padding(20)
        .background(
            RoundedRectangle(cornerRadius: 20)
                .fill(ThriveTheme.cardBackground)
                .shadow(color: Color.black.opacity(0.05), radius: 10, x: 0, y: 5)
        )
    }
}

struct ChallengeCard: View {
    let challenge: CommunityChallenge
    
    var body: some View {
        HStack(spacing: 16) {
            // Icon
            ZStack {
                RoundedRectangle(cornerRadius: 12)
                    .fill(challenge.color.opacity(0.1))
                    .frame(width: 60, height: 60)
                
                Image(systemName: challenge.icon)
                    .font(.title2)
                    .foregroundColor(challenge.color)
            }
            
            // Content
            VStack(alignment: .leading, spacing: 8) {
                Text(challenge.title)
                    .font(.headline)
                    .fontWeight(.medium)
                    .foregroundColor(ThriveTheme.textPrimary)
                
                Text(challenge.description)
                    .font(.subheadline)
                    .foregroundColor(ThriveTheme.textSecondary)
                
                HStack {
                    Label("\(challenge.participants) participants", systemImage: "person.3.fill")
                        .font(.caption)
                        .foregroundColor(ThriveTheme.textSecondary)
                    
                    Spacer()
                    
                    Text(challenge.difficulty)
                        .font(.caption)
                        .fontWeight(.medium)
                        .padding(.horizontal, 8)
                        .padding(.vertical, 2)
                        .background(
                            Capsule()
                                .fill(challenge.color.opacity(0.2))
                        )
                        .foregroundColor(challenge.color)
                }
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
            // Navigate to challenge details
        }
    }
}

struct LeaderboardTabView: View {
    let leaderboard = [
        LeaderboardEntry(name: "HealthMaster_Lee", xp: 2850, level: 5, avatar: "person.circle.fill", isCurrentUser: false),
        LeaderboardEntry(name: "FitnessKing_Wang", xp: 2650, level: 5, avatar: "person.circle.fill", isCurrentUser: false),
        LeaderboardEntry(name: "You", xp: 2450, level: 4, avatar: "person.circle.fill", isCurrentUser: true),
        LeaderboardEntry(name: "MeditationFairy", xp: 2200, level: 4, avatar: "person.circle.fill", isCurrentUser: false),
        LeaderboardEntry(name: "EarlyBird", xp: 1950, level: 3, avatar: "person.circle.fill", isCurrentUser: false)
    ]
    
    var body: some View {
        ScrollView {
            VStack(spacing: 24) {
                // Leaderboard header
                LeaderboardHeader()
                
                // Leaderboard list
                VStack(alignment: .leading, spacing: 16) {
                    Text("Weekly Leaderboard")
                        .font(.title2)
                        .fontWeight(.bold)
                        .foregroundColor(ThriveTheme.textPrimary)
                        .padding(.horizontal, 4)
                    
                    LazyVStack(spacing: 8) {
                        ForEach(Array(leaderboard.enumerated()), id: \.element.id) { index, entry in
                            LeaderboardRow(entry: entry, rank: index + 1)
                        }
                    }
                }
            }
            .padding(.horizontal, 16)
            .padding(.top, 16)
        }
    }
}

struct LeaderboardEntry: Identifiable {
    let id = UUID()
    let name: String
    let xp: Int
    let level: Int
    let avatar: String
    let isCurrentUser: Bool
}

struct LeaderboardHeader: View {
    var body: some View {
        VStack(spacing: 16) {
            HStack {
                VStack(alignment: .leading, spacing: 4) {
                    Text("Community Leaderboard")
                        .font(.title2)
                        .fontWeight(.bold)
                        .foregroundColor(ThriveTheme.textPrimary)
                    
                    Text("Progress together with friends")
                        .font(.subheadline)
                        .foregroundColor(ThriveTheme.textSecondary)
                }
                
                Spacer()
                
                Image(systemName: "crown.fill")
                    .font(.title)
                    .foregroundColor(ThriveTheme.softPink)
            }
            
            Text("You're ranked #3 this week, keep it up!")
                .font(.body)
                .foregroundColor(ThriveTheme.textSecondary)
                .multilineTextAlignment(.center)
        }
        .padding(20)
        .background(
            RoundedRectangle(cornerRadius: 20)
                .fill(ThriveTheme.cardBackground)
                .shadow(color: Color.black.opacity(0.05), radius: 10, x: 0, y: 5)
        )
    }
}

struct LeaderboardRow: View {
    let entry: LeaderboardEntry
    let rank: Int
    
    var body: some View {
        HStack(spacing: 16) {
            // Rank
            ZStack {
                Circle()
                    .fill(rank <= 3 ? ThriveTheme.softPink : ThriveTheme.textSecondary.opacity(0.2))
                    .frame(width: 40, height: 40)
                
                if rank <= 3 {
                    Image(systemName: "crown.fill")
                        .font(.title3)
                        .foregroundColor(.white)
                } else {
                    Text("\(rank)")
                        .font(.headline)
                        .fontWeight(.bold)
                        .foregroundColor(.white)
                }
            }
            
            // Avatar
            Image(systemName: entry.avatar)
                .font(.title2)
                .foregroundColor(entry.isCurrentUser ? ThriveTheme.primaryRed : ThriveTheme.textSecondary)
            
            // User info
            VStack(alignment: .leading, spacing: 4) {
                Text(entry.name)
                    .font(.headline)
                    .fontWeight(entry.isCurrentUser ? .bold : .medium)
                    .foregroundColor(entry.isCurrentUser ? ThriveTheme.primaryRed : ThriveTheme.textPrimary)
                
                Text("Level \(entry.level) • \(entry.xp) XP")
                    .font(.subheadline)
                    .foregroundColor(ThriveTheme.textSecondary)
            }
            
            Spacer()
        }
        .padding(16)
        .background(
            RoundedRectangle(cornerRadius: 12)
                .fill(entry.isCurrentUser ? ThriveTheme.primaryRed.opacity(0.1) : ThriveTheme.cardBackground)
        )
    }
}

struct MoveCirclesTabView: View {
    let circles = [
        MoveCircle(name: "Family Health Circle", members: 4, isPrivate: true, color: ThriveTheme.primaryRed),
        MoveCircle(name: "Office Buddies", members: 12, isPrivate: false, color: ThriveTheme.deepBlue),
        MoveCircle(name: "Fitness Friends", members: 8, isPrivate: true, color: ThriveTheme.lightBlue)
    ]
    
    var body: some View {
        ScrollView {
            VStack(spacing: 24) {
                // Create circle button
                CreateCircleCard()
                
                // My circles
                VStack(alignment: .leading, spacing: 16) {
                    Text("My Circles")
                        .font(.title2)
                        .fontWeight(.bold)
                        .foregroundColor(ThriveTheme.textPrimary)
                        .padding(.horizontal, 4)
                    
                    LazyVStack(spacing: 12) {
                        ForEach(circles) { circle in
                            MoveCircleCard(circle: circle)
                        }
                    }
                }
            }
            .padding(.horizontal, 16)
            .padding(.top, 16)
        }
    }
}

struct MoveCircle: Identifiable {
    let id = UUID()
    let name: String
    let members: Int
    let isPrivate: Bool
    let color: Color
}

struct CreateCircleCard: View {
    var body: some View {
        Button(action: {
            // Create circle logic
        }) {
            HStack(spacing: 16) {
                ZStack {
                    Circle()
                        .fill(ThriveTheme.primaryRed.opacity(0.1))
                        .frame(width: 60, height: 60)
                    
                    Image(systemName: "plus.circle.fill")
                        .font(.title)
                        .foregroundColor(ThriveTheme.primaryRed)
                }
                
                VStack(alignment: .leading, spacing: 4) {
                    Text("Create New Circle")
                        .font(.headline)
                        .fontWeight(.medium)
                        .foregroundColor(ThriveTheme.textPrimary)
                    
                    Text("Invite friends and family to live healthier together")
                        .font(.subheadline)
                        .foregroundColor(ThriveTheme.textSecondary)
                }
                
                Spacer()
                
                Image(systemName: "arrow.right")
                    .font(.caption)
                    .foregroundColor(ThriveTheme.textSecondary)
            }
            .padding(16)
            .background(
                RoundedRectangle(cornerRadius: 16)
                    .fill(ThriveTheme.cardBackground)
                    .overlay(
                        RoundedRectangle(cornerRadius: 16)
                            .stroke(ThriveTheme.primaryRed.opacity(0.3), style: StrokeStyle(lineWidth: 2, dash: [5]))
                    )
            )
        }
        .buttonStyle(PlainButtonStyle())
    }
}

struct MoveCircleCard: View {
    let circle: MoveCircle
    
    var body: some View {
        HStack(spacing: 16) {
            // Circle icon
            ZStack {
                Circle()
                    .fill(circle.color.opacity(0.1))
                    .frame(width: 60, height: 60)
                
                Image(systemName: circle.isPrivate ? "lock.fill" : "globe")
                    .font(.title2)
                    .foregroundColor(circle.color)
            }
            
            // Circle info
            VStack(alignment: .leading, spacing: 8) {
                HStack {
                    Text(circle.name)
                        .font(.headline)
                        .fontWeight(.medium)
                        .foregroundColor(ThriveTheme.textPrimary)
                    
                    Spacer()
                    
                    Text(circle.isPrivate ? "Private" : "Public")
                        .font(.caption)
                        .fontWeight(.medium)
                        .padding(.horizontal, 8)
                        .padding(.vertical, 2)
                        .background(
                            Capsule()
                                .fill(circle.color.opacity(0.2))
                        )
                        .foregroundColor(circle.color)
                }
                
                HStack {
                    Label("\(circle.members) members", systemImage: "person.3.fill")
                        .font(.caption)
                        .foregroundColor(ThriveTheme.textSecondary)
                    
                    Spacer()
                    
                    Text("Active")
                        .font(.caption)
                        .foregroundColor(ThriveTheme.lightBlue)
                }
            }
            
            Spacer()
            
            Image(systemName: "arrow.right")
                .font(.caption)
                .foregroundColor(ThriveTheme.textSecondary)
        }
        .padding(16)
        .background(
            RoundedRectangle(cornerRadius: 16)
                .fill(ThriveTheme.cardBackground)
                .shadow(color: Color.black.opacity(0.05), radius: 8, x: 0, y: 4)
        )
        .onTapGesture {
            // Navigate to circle details
        }
    }
}

#Preview {
    CommunityView()
}
