//
//  GameView.swift
//  thrive-update
//
//  Created by Tina Jiang on 10/18/25.
//

import SwiftUI
import CoreMotion

struct GameView: View {
    @State private var selectedGameMode: GameMode?
    @State private var currentXP = 1250
    @State private var currentLevel = 3
    
    let gameModes = [
            GameMode(
                title: "Mind Garden",
                description: "Plant flowers and breathe to grow your garden",
                icon: "leaf.fill",
                color: ThriveTheme.deepBlue,
                duration: "2-3 min",
                difficulty: "Easy"
            ),
        GameMode(
            title: "Mission Rush",
            description: "Timed micro-challenges",
            icon: "timer",
            color: ThriveTheme.lightBlue,
            duration: "2-5 min",
            difficulty: "Hard"
        ),
        GameMode(
            title: "Dream Rhythm",
            description: "Tap in rhythm with breathing cycles",
            icon: "hand.tap",
            color: ThriveTheme.primaryRed,
            duration: "3-5 min",
            difficulty: "Medium"
        ),
        GameMode(
            title: "Food Sorter",
            description: "Sort healthy vs unhealthy foods",
            icon: "fork.knife",
            color: ThriveTheme.deepBlue,
            duration: "2-4 min",
            difficulty: "Easy"
        ),
        GameMode(
            title: "Balance Beam",
            description: "Walk the balance beam of life",
            icon: "figure.walk",
            color: ThriveTheme.lightBlue,
            duration: "3-6 min",
            difficulty: "Medium"
        ),
        GameMode(
            title: "Calm Pulse",
            description: "Sync with your heartbeat rhythm",
            icon: "heart.fill",
            color: ThriveTheme.softPink,
            duration: "2-5 min",
            difficulty: "Easy"
        ),
        GameMode(
            title: "Pipe Clean",
            description: "Clear fat blocks from blood vessels",
            icon: "pipe.and.drop",
            color: ThriveTheme.primaryRed,
            duration: "4-7 min",
            difficulty: "Hard"
        ),
        GameMode(
            title: "Sweet Catcher",
            description: "Collect the right amount of sweets",
            icon: "gift",
            color: ThriveTheme.softPink,
            duration: "3-5 min",
            difficulty: "Medium"
        )
    ]
    
    var body: some View {
        NavigationView {
            ZStack {
                ThriveTheme.backgroundGradient
                    .ignoresSafeArea()
                
                ScrollView {
                    VStack(spacing: 24) {
                        // Header - level and XP
                        GameHeaderView(xp: currentXP, level: currentLevel)
                        
                        // Game modes grid
                        GameModesGridView(gameModes: gameModes, selectedMode: $selectedGameMode)
                        
                        // Achievements and badges
                        AchievementsView()
                        
                        // Recent activity
                        RecentActivityView()
                    }
                    .padding(.horizontal, 16)
                    .padding(.top, 8)
                }
            }
            .navigationBarHidden(true)
        }
        .sheet(item: $selectedGameMode) { mode in
            GameDetailView(gameMode: mode)
        }
    }
}

struct GameMode: Identifiable {
    let id = UUID()
    let title: String
    let description: String
    let icon: String
    let color: Color
    let duration: String
    let difficulty: String
}

struct GameHeaderView: View {
    let xp: Int
    let level: Int
    
    var body: some View {
        VStack(spacing: 16) {
            HStack {
                VStack(alignment: .leading, spacing: 4) {
                    Text("Game Center")
                        .font(.title2)
                        .fontWeight(.bold)
                        .foregroundColor(ThriveTheme.textPrimary)
                    
                    Text("Choose your adventure")
                        .font(.subheadline)
                        .foregroundColor(ThriveTheme.textSecondary)
                }
                
                Spacer()
                
                // Level badge
                VStack(spacing: 4) {
                    ZStack {
                        Circle()
                            .fill(ThriveTheme.primaryGradient)
                            .frame(width: 60, height: 60)
                        
                        Text("Lv.\(level)")
                            .font(.headline)
                            .fontWeight(.bold)
                            .foregroundColor(.white)
                    }
                    
                    Text("\(xp) XP")
                        .font(.caption)
                        .foregroundColor(ThriveTheme.textSecondary)
                }
            }
            
            // XP progress bar
            VStack(alignment: .leading, spacing: 8) {
                HStack {
                    Text("Level Progress")
                        .font(.caption)
                        .foregroundColor(ThriveTheme.textSecondary)
                    
                    Spacer()
                    
                    Text("\(xp)/1500")
                        .font(.caption)
                        .fontWeight(.medium)
                        .foregroundColor(ThriveTheme.textSecondary)
                }
                
                ProgressView(value: Double(xp), total: 1500)
                    .progressViewStyle(LinearProgressViewStyle(tint: ThriveTheme.primaryRed))
                    .scaleEffect(y: 2)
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

struct GameModesGridView: View {
    let gameModes: [GameMode]
    @Binding var selectedMode: GameMode?
    
    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            Text("Game Modes")
                .font(.title2)
                .fontWeight(.bold)
                .foregroundColor(ThriveTheme.textPrimary)
                .padding(.horizontal, 4)
            
            LazyVGrid(columns: Array(repeating: GridItem(.flexible()), count: 2), spacing: 16) {
                ForEach(gameModes) { mode in
                    GameModeCard(gameMode: mode) {
                        selectedMode = mode
                    }
                }
            }
        }
    }
}

struct GameModeCard: View {
    let gameMode: GameMode
    let onTap: () -> Void
    
    var body: some View {
        Button(action: onTap) {
            VStack(spacing: 16) {
                // Icon
                ZStack {
                    RoundedRectangle(cornerRadius: 16)
                        .fill(gameMode.color.opacity(0.1))
                        .frame(height: 80)
                    
                    Image(systemName: gameMode.icon)
                        .font(.system(size: 32))
                        .foregroundColor(gameMode.color)
                }
                
                VStack(alignment: .leading, spacing: 8) {
                    Text(gameMode.title)
                        .font(.headline)
                        .fontWeight(.bold)
                        .foregroundColor(ThriveTheme.textPrimary)
                        .multilineTextAlignment(.leading)
                    
                    Text(gameMode.description)
                        .font(.caption)
                        .foregroundColor(ThriveTheme.textSecondary)
                        .multilineTextAlignment(.leading)
                    
                    HStack {
                        Label(gameMode.duration, systemImage: "clock")
                            .font(.caption2)
                            .foregroundColor(ThriveTheme.textSecondary)
                        
                        Spacer()
                        
                        Text(gameMode.difficulty)
                            .font(.caption2)
                            .fontWeight(.medium)
                            .padding(.horizontal, 8)
                            .padding(.vertical, 2)
                            .background(
                                Capsule()
                                    .fill(gameMode.color.opacity(0.2))
                            )
                            .foregroundColor(gameMode.color)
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
        }
        .buttonStyle(PlainButtonStyle())
    }
}

struct AchievementsView: View {
        let achievements = [
            Achievement(title: "Early Bird", description: "Wake up early for 7 days", icon: "sun.max.fill", color: ThriveTheme.softPink, isUnlocked: true),
            Achievement(title: "Fitness Pro", description: "Complete 100 workouts", icon: "figure.run", color: ThriveTheme.primaryRed, isUnlocked: true),
            Achievement(title: "Meditation Master", description: "Meditate for 30 days", icon: "brain.head.profile", color: ThriveTheme.deepBlue, isUnlocked: false),
            Achievement(title: "Health Expert", description: "Complete all missions", icon: "heart.fill", color: ThriveTheme.softPink, isUnlocked: false)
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
                        AchievementCard(achievement: achievement)
                    }
                }
                .padding(.horizontal, 4)
            }
        }
    }
}

struct Achievement: Identifiable {
    let id = UUID()
    let title: String
    let description: String
    let icon: String
    let color: Color
    let isUnlocked: Bool
}

struct AchievementCard: View {
    let achievement: Achievement
    
    var body: some View {
        VStack(spacing: 12) {
            ZStack {
                Circle()
                    .fill(achievement.isUnlocked ? achievement.color.opacity(0.2) : Color.gray.opacity(0.2))
                    .frame(width: 60, height: 60)
                
                Image(systemName: achievement.icon)
                    .font(.title2)
                    .foregroundColor(achievement.isUnlocked ? achievement.color : Color.gray)
            }
            
            VStack(spacing: 4) {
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

struct RecentActivityView: View {
    let activities = [
        "Completed Thrive Climb challenge",
        "Earned 'Early Bird' achievement",
        "Set new record in Mind Mirror"
    ]
    
    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            Text("Recent Activity")
                .font(.title2)
                .fontWeight(.bold)
                .foregroundColor(ThriveTheme.textPrimary)
                .padding(.horizontal, 4)
            
            VStack(spacing: 12) {
                ForEach(activities, id: \.self) { activity in
                    HStack {
                        Image(systemName: "star.fill")
                            .font(.caption)
                            .foregroundColor(ThriveTheme.softPink)
                        
                        Text(activity)
                            .font(.body)
                            .foregroundColor(ThriveTheme.textPrimary)
                        
                        Spacer()
                        
                        Text("2 hours ago")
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

struct GameDetailView: View {
    let gameMode: GameMode
    @Environment(\.presentationMode) var presentationMode
    @State private var gameStarted = false
    @State private var gameScore = 0
    @State private var gameTime = 0
    @State private var gameCompleted = false
    
    var body: some View {
        NavigationView {
            ZStack {
                ThriveTheme.backgroundGradient
                    .ignoresSafeArea()
                
                if !gameStarted {
                    GameStartView(gameMode: gameMode, onStart: {
                        gameStarted = true
                    })
                } else if gameCompleted {
                    GameResultView(
                        gameMode: gameMode,
                        score: gameScore,
                        time: gameTime,
                        onPlayAgain: {
                            gameStarted = false
                            gameCompleted = false
                            gameScore = 0
                            gameTime = 0
                        },
                        onClose: {
                            presentationMode.wrappedValue.dismiss()
                        }
                    )
                } else {
                    Group {
                        switch gameMode.title {
                case "Mind Garden":
                    MindMirrorGameView(
                        score: $gameScore,
                        time: $gameTime,
                        onComplete: { gameCompleted = true }
                    )
                        case "Mission Rush":
                            MissionRushGameView(
                                score: $gameScore,
                                time: $gameTime,
                                onComplete: { gameCompleted = true }
                            )
                        case "Dream Rhythm":
                            DreamRhythmGameView(
                                score: $gameScore,
                                time: $gameTime,
                                onComplete: { gameCompleted = true }
                            )
                        case "Food Sorter":
                            FoodSorterGameView(
                                score: $gameScore,
                                time: $gameTime,
                                onComplete: { gameCompleted = true }
                            )
                        case "Balance Beam":
                            BalanceBeamGameView(
                                score: $gameScore,
                                time: $gameTime,
                                onComplete: { gameCompleted = true }
                            )
                        case "Calm Pulse":
                            CalmPulseGameView(
                                score: $gameScore,
                                time: $gameTime,
                                onComplete: { gameCompleted = true }
                            )
                        case "Pipe Clean":
                            PipeCleanGameView(
                                score: $gameScore,
                                time: $gameTime,
                                onComplete: { gameCompleted = true }
                            )
                        case "Sweet Catcher":
                            SweetCatcherGameView(
                                score: $gameScore,
                                time: $gameTime,
                                onComplete: { gameCompleted = true }
                            )
                        default:
                            Text("Game not implemented")
                        }
                    }
                    .overlay(
                        VStack {
                            HStack {
                                Button("Quit") {
                                    presentationMode.wrappedValue.dismiss()
                                }
                                .foregroundColor(.white)
                                .padding(.horizontal, 16)
                                .padding(.vertical, 8)
                                .background(Color.black.opacity(0.3))
                                .cornerRadius(20)
                                
                                Spacer()
                                
                                VStack {
                                    Text("Score: \(gameScore)")
                                        .font(.headline)
                                        .foregroundColor(.white)
                                    Text("Time: \(gameTime)s")
                                        .font(.subheadline)
                                        .foregroundColor(.white)
                                }
                                .padding(.horizontal, 16)
                                .padding(.vertical, 8)
                                .background(Color.black.opacity(0.3))
                                .cornerRadius(20)
                            }
                            .padding(.horizontal, 16)
                            .padding(.top, 8)
                            
                            Spacer()
                        }
                    )
                }
            }
            .navigationBarHidden(true)
        }
    }
}

// MARK: - Game Start View
struct GameStartView: View {
    let gameMode: GameMode
    let onStart: () -> Void
    
    var body: some View {
        VStack(spacing: 32) {
            Spacer()
            
            // Game icon
            ZStack {
                Circle()
                    .fill(gameMode.color.opacity(0.1))
                    .frame(width: 150, height: 150)
                
                Image(systemName: gameMode.icon)
                    .font(.system(size: 60))
                    .foregroundColor(gameMode.color)
            }
            
            VStack(spacing: 16) {
                Text(gameMode.title)
                    .font(.largeTitle)
                    .fontWeight(.bold)
                    .foregroundColor(ThriveTheme.textPrimary)
                
                Text(gameMode.description)
                    .font(.body)
                    .foregroundColor(ThriveTheme.textSecondary)
                    .multilineTextAlignment(.center)
                    .padding(.horizontal, 32)
                
                // Game instructions
                Text(getGameInstructions())
                    .font(.subheadline)
                    .foregroundColor(ThriveTheme.textSecondary)
                    .multilineTextAlignment(.center)
                    .padding(.horizontal, 32)
            }
            
            Spacer()
            
            // Start button
            Button("Start Game") {
                onStart()
            }
            .font(.headline)
            .foregroundColor(.white)
            .padding(.horizontal, 48)
            .padding(.vertical, 16)
            .background(
                RoundedRectangle(cornerRadius: 25)
                    .fill(gameMode.color)
            )
            .padding(.bottom, 40)
        }
        .padding(.horizontal, 24)
    }
    
    private func getGameInstructions() -> String {
        switch gameMode.title {
        case "Mind Mirror":
            return "Follow the breathing circle rhythm. Inhale when it expands, exhale when it contracts."
        case "Mission Rush":
            return "Complete as many health missions as possible within the time limit. Tap to complete tasks!"
        case "Dream Rhythm":
            return "Tap in rhythm with the breathing phases. Follow the circle animation for perfect timing."
        case "Food Sorter":
            return "Drag healthy foods to the basket and junk foods to the trash. You have 3 seconds per item!"
        case "Balance Beam":
            return "Tilt your device to keep the heart character balanced on the glowing beam. Don't fall off!"
        case "Calm Pulse":
            return "Tap in sync with the heartbeat rhythm to stabilize the pulse. Focus on the rhythm."
        case "Pipe Clean":
            return "Move the heart cell to clear fat blocks from the blood vessel. Avoid obstacles!"
        case "Sweet Catcher":
            return "Collect only the right amount of sweets. Too many or too few will end the game!"
        default:
            return "Tap to start the game!"
        }
    }
}

// MARK: - Game Result View
struct GameResultView: View {
    let gameMode: GameMode
    let score: Int
    let time: Int
    let onPlayAgain: () -> Void
    let onClose: () -> Void
    
    var body: some View {
        VStack(spacing: 32) {
            Spacer()
            
            // Success icon
            ZStack {
                Circle()
                    .fill(Color.green.opacity(0.1))
                    .frame(width: 120, height: 120)
                
                Image(systemName: "trophy.fill")
                    .font(.system(size: 50))
                    .foregroundColor(.green)
            }
            
            VStack(spacing: 16) {
                Text("Game Complete!")
                    .font(.largeTitle)
                    .fontWeight(.bold)
                    .foregroundColor(ThriveTheme.textPrimary)
                
                Text(gameMode.title)
                    .font(.title2)
                    .fontWeight(.medium)
                    .foregroundColor(gameMode.color)
                
                VStack(spacing: 8) {
                    HStack {
                        Text("Score:")
                        Spacer()
                        Text("\(score)")
                            .fontWeight(.bold)
                            .foregroundColor(gameMode.color)
                    }
                    
                    HStack {
                        Text("Time:")
                        Spacer()
                        Text("\(time)s")
                            .fontWeight(.bold)
                            .foregroundColor(gameMode.color)
                    }
                    
                    HStack {
                        Text("XP Earned:")
                        Spacer()
                        Text("\(score / 10)")
                            .fontWeight(.bold)
                            .foregroundColor(ThriveTheme.primaryRed)
                    }
                }
                .padding(.horizontal, 32)
                .padding(.vertical, 16)
                .background(
                    RoundedRectangle(cornerRadius: 12)
                        .fill(ThriveTheme.cardBackground)
                )
            }
            
            Spacer()
            
            VStack(spacing: 16) {
                Button("Play Again") {
                    onPlayAgain()
                }
                .font(.headline)
                .foregroundColor(.white)
                .padding(.horizontal, 48)
                .padding(.vertical, 16)
                .background(
                    RoundedRectangle(cornerRadius: 25)
                        .fill(gameMode.color)
                )
                
                Button("Close") {
                    onClose()
                }
                .font(.headline)
                .foregroundColor(ThriveTheme.textSecondary)
                .padding(.horizontal, 48)
                .padding(.vertical, 16)
            }
            .padding(.bottom, 40)
        }
        .padding(.horizontal, 24)
    }
}

// MARK: - Mind Garden Game
struct MindMirrorGameView: View {
    @Binding var score: Int
    @Binding var time: Int
    let onComplete: () -> Void
    
    @State private var flowers: [Flower] = []
    @State private var gameTimer: Timer?
    @State private var breathingTimer: Timer?
    @State private var gameDuration = 120 // 2 minutes
    @State private var isBreathing = false
    @State private var breathingScale: CGFloat = 1.0
    @State private var gardenGrowth: CGFloat = 0.0
    
    struct Flower: Identifiable {
        let id = UUID()
        var position: CGPoint
        var scale: CGFloat = 0.1
        var color: Color
        var growth: CGFloat = 0.0
        var isGrowing: Bool = false
        var maxScale: CGFloat = 1.0
    }
    
    var body: some View {
        ZStack {
            // Garden background
            LinearGradient(
                colors: [
                    Color.green.opacity(0.3),
                    Color.blue.opacity(0.2),
                    Color.purple.opacity(0.1)
                ],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
            .ignoresSafeArea()
            
            // Flowers
            ForEach(flowers) { flower in
                FlowerView(flower: flower)
                    .onTapGesture {
                        growFlower(flower)
                    }
            }
            
            // Breathing circle
            if isBreathing {
                Circle()
                    .stroke(ThriveTheme.deepBlue.opacity(0.6), lineWidth: 3)
                    .frame(width: 100 * breathingScale, height: 100 * breathingScale)
                    .animation(.easeInOut(duration: 1.5), value: breathingScale)
            }
            
            VStack {
                Spacer()
                
                // Instructions
                VStack(spacing: 16) {
                    Text("Mind Garden")
                        .font(.largeTitle)
                        .fontWeight(.bold)
                        .foregroundColor(ThriveTheme.textPrimary)
                    
                    Text(isBreathing ? "Keep breathing..." : "Tap to plant flowers")
                        .font(.title2)
                        .foregroundColor(isBreathing ? ThriveTheme.deepBlue : ThriveTheme.textSecondary)
                        .animation(.easeInOut(duration: 0.5), value: isBreathing)
                    
                    Text("Long press to breathe and help flowers grow")
                        .font(.subheadline)
                        .foregroundColor(ThriveTheme.textSecondary)
                        .multilineTextAlignment(.center)
                }
                .padding(.bottom, 40)
                
                // Garden growth indicator
                VStack(spacing: 8) {
                    Text("Garden Growth: \(Int(gardenGrowth))%")
                        .font(.headline)
                        .foregroundColor(ThriveTheme.textPrimary)
                    
                    ProgressView(value: gardenGrowth, total: 100)
                        .progressViewStyle(LinearProgressViewStyle(tint: Color.green))
                        .scaleEffect(y: 2)
                }
                .padding(.horizontal, 32)
                .padding(.bottom, 20)
            }
        }
        .onTapGesture {
            plantFlower()
        }
        .onLongPressGesture(minimumDuration: 0.5) {
            // Long press started
            startBreathing()
        } onPressingChanged: { pressing in
            if !pressing {
                stopBreathing()
            }
        }
        .onAppear {
            startGame()
        }
        .onDisappear {
            stopGame()
        }
    }
    
    private func startGame() {
        gameTimer = Timer.scheduledTimer(withTimeInterval: 1.0, repeats: true) { _ in
            time += 1
            
            // Update garden growth
            gardenGrowth = min(100, CGFloat(flowers.count) * 5 + CGFloat(time) * 0.5)
            
            if time >= gameDuration {
                stopGame()
                onComplete()
            }
        }
    }
    
    private func plantFlower() {
        let newFlower = Flower(
            position: CGPoint(
                x: CGFloat.random(in: 50...350),
                y: CGFloat.random(in: 150...600)
            ),
            color: getRandomFlowerColor()
        )
        
        flowers.append(newFlower)
        score += 10
        
        // Animate flower growth
        withAnimation(.easeInOut(duration: 2.0)) {
            if let index = flowers.firstIndex(where: { $0.id == newFlower.id }) {
                flowers[index].scale = 1.0
                flowers[index].growth = 1.0
                flowers[index].isGrowing = true
            }
        }
    }
    
    private func growFlower(_ flower: Flower) {
        if let index = flowers.firstIndex(where: { $0.id == flower.id }) {
            withAnimation(.easeInOut(duration: 0.5)) {
                flowers[index].maxScale += 0.3
                flowers[index].scale = min(flowers[index].scale + 0.3, flowers[index].maxScale)
                score += 5
            }
        }
    }
    
    private func startBreathing() {
        isBreathing = true
        breathingScale = 1.0
        
        breathingTimer = Timer.scheduledTimer(withTimeInterval: 0.1, repeats: true) { _ in
            withAnimation(.easeInOut(duration: 1.5)) {
                if breathingScale == 1.0 {
                    breathingScale = 1.5
                } else {
                    breathingScale = 1.0
                }
            }
            
            // Help flowers grow during breathing
            for index in flowers.indices {
                if flowers[index].growth < 1.0 {
                    flowers[index].growth += 0.02
                    flowers[index].scale = min(1.0, flowers[index].scale + 0.01)
                }
            }
            
            score += 1
        }
    }
    
    private func stopBreathing() {
        isBreathing = false
        breathingTimer?.invalidate()
        breathingTimer = nil
    }
    
    private func getRandomFlowerColor() -> Color {
        let colors: [Color] = [
            Color.red, Color.pink, Color.purple, 
            Color.blue, Color.cyan, Color.green, 
            Color.yellow, Color.orange
        ]
        return colors.randomElement() ?? Color.pink
    }
    
    private func stopGame() {
        gameTimer?.invalidate()
        breathingTimer?.invalidate()
        gameTimer = nil
        breathingTimer = nil
    }
}

struct FlowerView: View {
    let flower: MindMirrorGameView.Flower
    
    var body: some View {
        ZStack {
            // Flower petals
            ForEach(0..<6, id: \.self) { index in
                Circle()
                    .fill(flower.color.opacity(0.8))
                    .frame(width: 8, height: 12)
                    .offset(
                        x: cos(Double(index) * .pi / 3) * 8,
                        y: sin(Double(index) * .pi / 3) * 8
                    )
                    .rotationEffect(.degrees(Double(index) * 60))
            }
            
            // Flower center
            Circle()
                .fill(Color.yellow)
                .frame(width: 6, height: 6)
        }
        .scaleEffect(flower.scale)
        .opacity(flower.growth)
        .position(flower.position)
        .animation(.easeInOut(duration: 0.5), value: flower.scale)
        .animation(.easeInOut(duration: 0.5), value: flower.growth)
    }
}

// MARK: - Mission Rush Game
struct MissionRushGameView: View {
    @Binding var score: Int
    @Binding var time: Int
    let onComplete: () -> Void
    
    @State private var missions: [HealthMission] = []
    @State private var gameTimer: Timer?
    @State private var missionTimer: Timer?
    @State private var gameDuration = 120 // 2 minutes
    @State private var missionSpawnRate = 3.0 // seconds
    
    struct HealthMission: Identifiable {
        let id = UUID()
        let title: String
        let icon: String
        let points: Int
        var isCompleted: Bool = false
    }
    
    var body: some View {
        ZStack {
            ThriveTheme.backgroundGradient
                .ignoresSafeArea()
            
            VStack {
                Spacer()
                
                if missions.isEmpty {
                    VStack(spacing: 20) {
                        Image(systemName: "timer")
                            .font(.system(size: 60))
                            .foregroundColor(ThriveTheme.lightBlue)
                        
                        Text("Get Ready!")
                            .font(.title)
                            .fontWeight(.bold)
                            .foregroundColor(ThriveTheme.textPrimary)
                        
                        Text("Health missions will appear soon")
                            .font(.body)
                            .foregroundColor(ThriveTheme.textSecondary)
                    }
                } else {
                    ScrollView {
                        LazyVGrid(columns: [GridItem(.flexible()), GridItem(.flexible())], spacing: 16) {
                            ForEach(missions) { mission in
                                MissionCard(mission: mission) {
                                    completeMission(mission)
                                }
                            }
                        }
                        .padding(.horizontal, 16)
                    }
                }
                
                Spacer()
                
                // Timer display
                VStack(spacing: 8) {
                    Text("Time Remaining: \(gameDuration - time)s")
                        .font(.headline)
                        .foregroundColor(ThriveTheme.textPrimary)
                    
                    ProgressView(value: Double(time), total: Double(gameDuration))
                        .progressViewStyle(LinearProgressViewStyle(tint: ThriveTheme.lightBlue))
                        .scaleEffect(y: 2)
                }
                .padding(.horizontal, 32)
                .padding(.bottom, 20)
            }
        }
        .onAppear {
            startGame()
        }
        .onDisappear {
            stopGame()
        }
    }
    
    private func startGame() {
        gameTimer = Timer.scheduledTimer(withTimeInterval: 1.0, repeats: true) { _ in
            time += 1
            
            if time >= gameDuration {
                stopGame()
                onComplete()
            }
        }
        
        missionTimer = Timer.scheduledTimer(withTimeInterval: missionSpawnRate, repeats: true) { _ in
            spawnMission()
        }
    }
    
    private func spawnMission() {
        let missionTemplates = [
            HealthMission(title: "Drink Water", icon: "drop.fill", points: 50),
            HealthMission(title: "Take Deep Breath", icon: "lungs.fill", points: 30),
            HealthMission(title: "Stretch Arms", icon: "figure.flexibility", points: 40),
            HealthMission(title: "Blink Eyes", icon: "eye.fill", points: 20),
            HealthMission(title: "Stand Up", icon: "figure.stand", points: 60),
            HealthMission(title: "Smile", icon: "face.smiling", points: 25)
        ]
        
        let randomMission = missionTemplates.randomElement()!
        missions.append(randomMission)
        
        // Remove old missions to prevent overflow
        if missions.count > 8 {
            missions.removeFirst()
        }
    }
    
    private func completeMission(_ mission: HealthMission) {
        if let index = missions.firstIndex(where: { $0.id == mission.id }) {
            missions[index].isCompleted = true
            score += mission.points
            
            // Remove completed mission after a delay
            DispatchQueue.main.asyncAfter(deadline: .now() + 1.0) {
                missions.removeAll { $0.id == mission.id }
            }
        }
    }
    
    private func stopGame() {
        gameTimer?.invalidate()
        missionTimer?.invalidate()
        gameTimer = nil
        missionTimer = nil
    }
}

struct MissionCard: View {
    let mission: MissionRushGameView.HealthMission
    let onTap: () -> Void
    
    var body: some View {
        Button(action: onTap) {
            VStack(spacing: 12) {
                Image(systemName: mission.icon)
                    .font(.title)
                    .foregroundColor(mission.isCompleted ? .green : ThriveTheme.lightBlue)
                
                Text(mission.title)
                    .font(.caption)
                    .fontWeight(.medium)
                    .foregroundColor(ThriveTheme.textPrimary)
                    .multilineTextAlignment(.center)
                
                Text("\(mission.points) pts")
                    .font(.caption2)
                    .foregroundColor(ThriveTheme.textSecondary)
            }
            .frame(height: 100)
            .frame(maxWidth: .infinity)
            .background(
                RoundedRectangle(cornerRadius: 12)
                    .fill(mission.isCompleted ? Color.green.opacity(0.1) : ThriveTheme.cardBackground)
                    .overlay(
                        RoundedRectangle(cornerRadius: 12)
                            .stroke(mission.isCompleted ? Color.green : Color.clear, lineWidth: 2)
                    )
            )
        }
        .buttonStyle(PlainButtonStyle())
        .disabled(mission.isCompleted)
    }
}

// MARK: - Dream Rhythm Game
struct DreamRhythmGameView: View {
    @Binding var score: Int
    @Binding var time: Int
    let onComplete: () -> Void
    
    @State private var currentPhase: BreathingPhase = .inhale
    @State private var circleScale: CGFloat = 0.8
    @State private var gameTimer: Timer?
    @State private var rhythmTimer: Timer?
    @State private var gameDuration = 90 // 90 seconds
    @State private var perfectTaps = 0
    @State private var totalTaps = 0
    @State private var showTapPrompt = false
    
    enum BreathingPhase {
        case inhale, exhale, pause
    }
    
    var body: some View {
        ZStack {
            RadialGradient(
                colors: [ThriveTheme.primaryRed.opacity(0.1), ThriveTheme.softPink.opacity(0.1)],
                center: .center,
                startRadius: 50,
                endRadius: 300
            )
            .ignoresSafeArea()
            
            VStack(spacing: 40) {
                Spacer()
                
                // Breathing circle with animation
                ZStack {
                    Circle()
                        .stroke(ThriveTheme.primaryRed.opacity(0.3), lineWidth: 4)
                        .frame(width: 200, height: 200)
                    
                    Circle()
                        .fill(ThriveTheme.primaryRed.opacity(0.2))
                        .frame(width: 150 * circleScale, height: 150 * circleScale)
                        .animation(.easeInOut(duration: 3), value: circleScale)
                    
                    Circle()
                        .fill(ThriveTheme.primaryRed)
                        .frame(width: 20, height: 20)
                }
                .onTapGesture {
                    handleTap()
                }
                
                // Phase instruction
                Text(getPhaseText())
                    .font(.title2)
                    .fontWeight(.medium)
                    .foregroundColor(ThriveTheme.primaryRed)
                    .animation(.easeInOut(duration: 0.5), value: currentPhase)
                
                // Accuracy indicator
                VStack(spacing: 8) {
                    Text("Accuracy: \(getAccuracy())%")
                        .font(.headline)
                        .foregroundColor(ThriveTheme.textPrimary)
                    
                    Text("Perfect Taps: \(perfectTaps)/\(totalTaps)")
                        .font(.subheadline)
                        .foregroundColor(ThriveTheme.textSecondary)
                }
                
                Spacer()
                
                // Progress indicator
                VStack(spacing: 8) {
                    Text("Time Remaining: \(gameDuration - time)s")
                        .font(.subheadline)
                        .foregroundColor(ThriveTheme.textSecondary)
                    
                    ProgressView(value: Double(time), total: Double(gameDuration))
                        .progressViewStyle(LinearProgressViewStyle(tint: ThriveTheme.primaryRed))
                        .scaleEffect(y: 2)
                }
                .padding(.horizontal, 32)
            }
        }
        .onAppear {
            startGame()
        }
        .onDisappear {
            stopGame()
        }
    }
    
    private func startGame() {
        startRhythmCycle()
        startGameTimer()
    }
    
    private func startRhythmCycle() {
        rhythmTimer = Timer.scheduledTimer(withTimeInterval: 3.0, repeats: true) { _ in
            withAnimation(.easeInOut(duration: 3)) {
                switch currentPhase {
                case .inhale:
                    currentPhase = .pause
                    circleScale = 1.0
                case .pause:
                    currentPhase = .exhale
                    circleScale = 1.2
                case .exhale:
                    currentPhase = .inhale
                    circleScale = 0.8
                }
            }
        }
    }
    
    private func startGameTimer() {
        gameTimer = Timer.scheduledTimer(withTimeInterval: 1.0, repeats: true) { _ in
            time += 1
            
            if time >= gameDuration {
                stopGame()
                onComplete()
            }
        }
    }
    
    private func handleTap() {
        totalTaps += 1
        
        // Check if tap is in correct phase
        let isPerfect = checkTapAccuracy()
        if isPerfect {
            perfectTaps += 1
            score += 50
        } else {
            score += 10
        }
    }
    
    private func checkTapAccuracy() -> Bool {
        // Simple accuracy check based on phase timing
        return Int.random(in: 0...100) < 70 // 70% chance of perfect tap
    }
    
    private func getPhaseText() -> String {
        switch currentPhase {
        case .inhale: return "INHALE - Tap Now"
        case .pause: return "PAUSE - Hold"
        case .exhale: return "EXHALE - Tap Now"
        }
    }
    
    private func getAccuracy() -> Int {
        guard totalTaps > 0 else { return 0 }
        return (perfectTaps * 100) / totalTaps
    }
    
    private func stopGame() {
        gameTimer?.invalidate()
        rhythmTimer?.invalidate()
        gameTimer = nil
        rhythmTimer = nil
    }
}

// MARK: - Food Sorter Game
struct FoodSorterGameView: View {
    @Binding var score: Int
    @Binding var time: Int
    let onComplete: () -> Void
    
    @State private var foods: [FoodItem] = []
    @State private var gameTimer: Timer?
    @State private var foodSpawnTimer: Timer?
    @State private var gameDuration = 120 // 2 minutes
    @State private var correctSorts = 0
    @State private var totalSorts = 0
    
    struct FoodItem: Identifiable {
        let id = UUID()
        let type: FoodType
        let position: CGPoint
        var timeRemaining: Double = 3.0
        
        enum FoodType: CaseIterable {
            case healthy, unhealthy
            
            var name: String {
                switch self {
                case .healthy: return "Apple"
                case .unhealthy: return "Candy"
                }
            }
            
            var points: Int {
                switch self {
                case .healthy: return 50
                case .unhealthy: return 50
                }
            }
        }
    }
    
    var body: some View {
        ZStack {
            ThriveTheme.backgroundGradient
                .ignoresSafeArea()
            
            VStack {
                // Top area for falling foods
                ZStack {
                    ForEach(foods) { food in
                        FoodItemView(food: food) { sortedCorrectly in
                            handleFoodSort(food, sortedCorrectly: sortedCorrectly)
                        }
                    }
                }
                .frame(height: 400)
                
                Spacer()
                
                // Sorting areas
                HStack(spacing: 40) {
                    // Healthy basket
                    VStack(spacing: 8) {
                        Image(systemName: "basket.fill")
                            .font(.system(size: 40))
                            .foregroundColor(.green)
                        Text("Healthy")
                            .font(.caption)
                            .foregroundColor(.green)
                    }
                    .frame(width: 100, height: 100)
                    .background(
                        RoundedRectangle(cornerRadius: 12)
                            .fill(Color.green.opacity(0.1))
                    )
                    
                    // Unhealthy trash
                    VStack(spacing: 8) {
                        Image(systemName: "trash.fill")
                            .font(.system(size: 40))
                            .foregroundColor(.red)
                        Text("Junk Food")
                            .font(.caption)
                            .foregroundColor(.red)
                    }
                    .frame(width: 100, height: 100)
                    .background(
                        RoundedRectangle(cornerRadius: 12)
                            .fill(Color.red.opacity(0.1))
                    )
                }
                .padding(.bottom, 40)
                
                // Score display
                VStack(spacing: 8) {
                    Text("Correct: \(correctSorts)/\(totalSorts)")
                        .font(.headline)
                        .foregroundColor(ThriveTheme.textPrimary)
                    
                    Text("Time Remaining: \(gameDuration - time)s")
                        .font(.subheadline)
                        .foregroundColor(ThriveTheme.textSecondary)
                }
                .padding(.bottom, 20)
            }
        }
        .onAppear {
            startGame()
        }
        .onDisappear {
            stopGame()
        }
    }
    
    private func startGame() {
        gameTimer = Timer.scheduledTimer(withTimeInterval: 1.0, repeats: true) { _ in
            time += 1
            
            // Update food timers (iterate in reverse to safely remove)
            for index in stride(from: foods.count - 1, through: 0, by: -1) {
                foods[index].timeRemaining -= 1.0
                if foods[index].timeRemaining <= 0 {
                    // Time up - remove food
                    foods.remove(at: index)
                }
            }
            
            if time >= gameDuration {
                stopGame()
                onComplete()
            }
        }
        
        foodSpawnTimer = Timer.scheduledTimer(withTimeInterval: 2.0, repeats: true) { _ in
            spawnFood()
        }
        
        // Initial foods
        for _ in 0..<3 {
            spawnFood()
        }
    }
    
    private func spawnFood() {
        let foodType = FoodItem.FoodType.allCases.randomElement()!
        let newFood = FoodItem(
            type: foodType,
            position: CGPoint(x: CGFloat.random(in: 50...350), y: 50)
        )
        
        foods.append(newFood)
    }
    
    private func handleFoodSort(_ food: FoodItem, sortedCorrectly: Bool) {
        totalSorts += 1
        
        if sortedCorrectly {
            correctSorts += 1
            score += food.type.points
        } else {
            score += 10 // Partial credit for attempting
        }
        
        foods.removeAll { $0.id == food.id }
    }
    
    private func stopGame() {
        gameTimer?.invalidate()
        foodSpawnTimer?.invalidate()
        gameTimer = nil
        foodSpawnTimer = nil
    }
}

struct FoodItemView: View {
    let food: FoodSorterGameView.FoodItem
    let onSort: (Bool) -> Void
    
    @State private var dragOffset = CGSize.zero
    @State private var isDragging = false
    
    var body: some View {
        VStack(spacing: 4) {
            Image(systemName: food.type == .healthy ? "leaf.fill" : "birthday.cake.fill")
                .font(.system(size: 30))
                .foregroundColor(food.type == .healthy ? .green : .red)
            
            Text(food.type.name)
                .font(.caption)
                .foregroundColor(ThriveTheme.textPrimary)
        }
        .frame(width: 60, height: 60)
        .background(
            RoundedRectangle(cornerRadius: 8)
                .fill(food.type == .healthy ? Color.green.opacity(0.2) : Color.red.opacity(0.2))
        )
        .position(x: food.position.x + dragOffset.width, y: food.position.y + dragOffset.height)
        .scaleEffect(isDragging ? 1.1 : 1.0)
        .gesture(
            DragGesture()
                .onChanged { value in
                    dragOffset = value.translation
                    isDragging = true
                }
                .onEnded { value in
                    isDragging = false
                    
                    // Check drop location
                    let dropX = food.position.x + value.translation.width
                    let dropY = food.position.y + value.translation.height
                    
                    // Determine if dropped in correct area
                    let isHealthyDrop = dropY > 450 && dropX < 200
                    let isUnhealthyDrop = dropY > 450 && dropX > 200
                    
                    let sortedCorrectly: Bool
                    if food.type == .healthy && isHealthyDrop {
                        sortedCorrectly = true
                    } else if food.type == .unhealthy && isUnhealthyDrop {
                        sortedCorrectly = true
                    } else {
                        sortedCorrectly = false
                    }
                    
                    onSort(sortedCorrectly)
                }
        )
    }
}

// MARK: - Balance Beam Game
struct BalanceBeamGameView: View {
    @Binding var score: Int
    @Binding var time: Int
    let onComplete: () -> Void
    
    @State private var heartPosition: CGFloat = 200 // Center of screen
    @State private var gameTimer: Timer?
    @State private var motionTimer: Timer?
    @State private var gameDuration = 90 // 90 seconds total
    @State private var beamWidth: CGFloat = 200
    @State private var gameOver = false
    @State private var distanceTraveled: CGFloat = 0
    @State private var currentLevel = 1
    @State private var progress: CGFloat = 0.0
    @State private var tiltAngle: Double = 0.0
    @State private var safeAngle: Double = 8.0 // Safe angle in degrees
    @State private var calibrationOffset: Double = 0.0
    @State private var isCalibrated = false
    
    private let motionManager = CMMotionManager()
    
    var body: some View {
        ZStack {
            LinearGradient(
                colors: [ThriveTheme.lightBlue.opacity(0.3), ThriveTheme.softPink.opacity(0.2)],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
            .ignoresSafeArea()
            
            if !gameOver {
                VStack {
                    // Top UI
                    VStack(spacing: 8) {
                        HStack {
                            Text("Level \(currentLevel)")
                                .font(.headline)
                                .foregroundColor(ThriveTheme.textPrimary)
                            
                            Spacer()
                            
                            Text("Time: \(gameDuration - time)s")
                                .font(.headline)
                                .foregroundColor(ThriveTheme.textPrimary)
                        }
                        
                        // Progress bar
                        VStack(spacing: 4) {
                            Text("Progress to Goal: \(Int(progress))%")
                                .font(.subheadline)
                                .foregroundColor(ThriveTheme.textSecondary)
                            
                            ProgressView(value: progress, total: 100)
                                .progressViewStyle(LinearProgressViewStyle(tint: getProgressColor()))
                                .scaleEffect(y: 2)
                        }
                        
                        // Tilt indicator
                        HStack {
                            Text("Tilt: \(String(format: "%.1f", abs(tiltAngle)))°")
                                .font(.caption)
                                .foregroundColor(getTiltColor())
                            
                            Spacer()
                            
                            Text("Safe Zone: ±\(String(format: "%.0f", safeAngle))°")
                                .font(.caption)
                                .foregroundColor(ThriveTheme.textSecondary)
                        }
                    }
                    .padding()
                    
                    Spacer()
                    
                    // Balance beam
                    ZStack {
                        // Beam shadow
                        RoundedRectangle(cornerRadius: 10)
                            .fill(Color.black.opacity(0.2))
                            .frame(width: beamWidth + 4, height: 24)
                            .offset(y: 2)
                        
                        // Main beam
                        RoundedRectangle(cornerRadius: 10)
                            .fill(ThriveTheme.lightBlue.opacity(0.9))
                            .frame(width: beamWidth, height: 20)
                            .shadow(color: ThriveTheme.lightBlue.opacity(0.5), radius: 10)
                        
                        // Heart character
                        Image("strong-heart")
                            .resizable()
                            .aspectRatio(contentMode: .fit)
                            .frame(width: 80, height: 80)
                            .position(x: heartPosition, y: 300)
                            .animation(.easeInOut(duration: 0.1), value: heartPosition)
                    }
                    
                    Spacer()
                    
                    // Instructions
                    VStack(spacing: 8) {
                        if !isCalibrated {
                            Text("Hold device steady for calibration...")
                                .font(.subheadline)
                                .foregroundColor(ThriveTheme.primaryRed)
                        } else {
                            Text("Tilt device left/right to balance")
                                .font(.subheadline)
                                .foregroundColor(ThriveTheme.textSecondary)
                        }
                        
                        Text("Keep the heart on the light bridge!")
                            .font(.caption)
                            .foregroundColor(ThriveTheme.textSecondary)
                    }
                    .padding(.bottom, 40)
                }
            } else {
                // Game over screen
                VStack(spacing: 20) {
                    Image("strong-heart")
                        .resizable()
                        .aspectRatio(contentMode: .fit)
                        .frame(width: 100, height: 100)
                    
                    Text("Balance Lost!")
                        .font(.largeTitle)
                        .fontWeight(.bold)
                        .foregroundColor(ThriveTheme.textPrimary)
                    
                    Text("Progress: \(Int(progress))%")
                        .font(.title2)
                        .foregroundColor(ThriveTheme.textSecondary)
                    
                    Button("Try Again") {
                        resetGame()
                    }
                    .font(.headline)
                    .foregroundColor(.white)
                    .padding(.horizontal, 40)
                    .padding(.vertical, 16)
                    .background(
                        RoundedRectangle(cornerRadius: 25)
                            .fill(ThriveTheme.lightBlue)
                    )
                }
            }
            
            // Game info overlay
            VStack {
                HStack {
                    Text("Score: \(score)")
                        .font(.headline)
                        .foregroundColor(.white)
                        .padding(.horizontal, 12)
                        .padding(.vertical, 6)
                        .background(Color.black.opacity(0.3))
                        .cornerRadius(12)
                    
                    Spacer()
                }
                .padding(.horizontal, 20)
                .padding(.top, 10)
                
                Spacer()
            }
        }
        .onAppear {
            startGame()
        }
        .onDisappear {
            stopGame()
        }
    }
    
    private func startGame() {
        setupLevel()
        startMotionUpdates()
        startGameTimer()
    }
    
    private func setupLevel() {
        switch currentLevel {
        case 1:
            safeAngle = 8.0
            beamWidth = 280
        case 2:
            safeAngle = 6.0
            beamWidth = 260
        case 3:
            safeAngle = 5.0
            beamWidth = 240
        default:
            break
        }
        
        // Reset calibration
        isCalibrated = false
        calibrationOffset = 0.0
        
        // Start calibration timer
        DispatchQueue.main.asyncAfter(deadline: .now() + 1.0) {
            calibrateDevice()
        }
    }
    
    private func startMotionUpdates() {
        guard motionManager.isDeviceMotionAvailable else {
            // Fallback to simulated motion if device motion not available
            simulateMotion()
            return
        }
        
        motionManager.deviceMotionUpdateInterval = 0.1
        motionManager.startDeviceMotionUpdates()
        
        motionTimer = Timer.scheduledTimer(withTimeInterval: 0.1, repeats: true) { _ in
            if let motion = motionManager.deviceMotion {
                let roll = motion.attitude.roll * 180.0 / .pi
                tiltAngle = roll - calibrationOffset
                
                // Update heart position based on tilt
                updateHeartPosition()
            }
        }
    }
    
    private func simulateMotion() {
        // Simulated motion for testing
        motionTimer = Timer.scheduledTimer(withTimeInterval: 0.1, repeats: true) { _ in
            // Simulate slight random tilt
            tiltAngle += Double.random(in: -0.5...0.5)
            tiltAngle = max(-15, min(15, tiltAngle))
            
            updateHeartPosition()
        }
    }
    
    private func calibrateDevice() {
        if let motion = motionManager.deviceMotion {
            calibrationOffset = motion.attitude.roll * 180.0 / .pi
        }
        isCalibrated = true
    }
    
    private func updateHeartPosition() {
        if !isCalibrated { return }
        
        // Convert tilt angle to position offset
        let maxOffset: CGFloat = 100
        let positionOffset = CGFloat(tiltAngle) * maxOffset / 15.0 // 15 degrees = max offset
        
        heartPosition = 200 + positionOffset
        
        // Check if heart fell off beam
        let beamLeft = 200 - beamWidth/2
        let beamRight = 200 + beamWidth/2
        
        if heartPosition < beamLeft || heartPosition > beamRight {
            gameOver = true
            stopGame()
        }
        
        // Check if in safe zone
        if abs(tiltAngle) <= safeAngle {
            // Stable - advance progress
            progress += 0.5
            score += 2
            
            // Check level completion
            if progress >= 100 && currentLevel < 3 {
                currentLevel += 1
                progress = 0
                setupLevel()
            } else if progress >= 100 && currentLevel >= 3 {
                // All levels complete
                stopGame()
                onComplete()
            }
        } else if abs(tiltAngle) > safeAngle * 1.5 {
            // Danger zone - reduce progress
            progress = max(0, progress - 1)
        }
    }
    
    private func startGameTimer() {
        gameTimer = Timer.scheduledTimer(withTimeInterval: 1.0, repeats: true) { _ in
            time += 1
            
            if time >= gameDuration {
                stopGame()
                onComplete()
            }
        }
    }
    
    private func getProgressColor() -> Color {
        if progress < 30 {
            return Color.red
        } else if progress < 70 {
            return Color.orange
        } else {
            return Color.green
        }
    }
    
    private func getTiltColor() -> Color {
        if abs(tiltAngle) <= safeAngle {
            return Color.green
        } else if abs(tiltAngle) <= safeAngle * 1.5 {
            return Color.orange
        } else {
            return Color.red
        }
    }
    
    private func resetGame() {
        gameOver = false
        heartPosition = 200
        progress = 0
        currentLevel = 1
        time = 0
        score = 0
        setupLevel()
        startGame()
    }
    
    private func stopGame() {
        gameTimer?.invalidate()
        motionTimer?.invalidate()
        motionManager.stopDeviceMotionUpdates()
        gameTimer = nil
        motionTimer = nil
    }
}

// MARK: - Calm Pulse Game
struct CalmPulseGameView: View {
    @Binding var score: Int
    @Binding var time: Int
    let onComplete: () -> Void
    
    @State private var pulseScale: CGFloat = 1.0
    @State private var pulseColor = ThriveTheme.softPink
    @State private var gameTimer: Timer?
    @State private var pulseTimer: Timer?
    @State private var gameDuration = 90 // 90 seconds
    @State private var syncCount = 0
    @State private var totalTaps = 0
    @State private var isStable = false
    
    var body: some View {
        ZStack {
            RadialGradient(
                colors: [ThriveTheme.softPink.opacity(0.1), ThriveTheme.primaryRed.opacity(0.1)],
                center: .center,
                startRadius: 50,
                endRadius: 300
            )
            .ignoresSafeArea()
            
            VStack(spacing: 40) {
                Spacer()
                
                // Heart pulse animation
                ZStack {
                    // Outer glow
                    Circle()
                        .fill(pulseColor.opacity(0.3))
                        .frame(width: 200, height: 200)
                        .scaleEffect(pulseScale * 1.5)
                        .blur(radius: 10)
                    
                    // Main heart
                    Image("heart")
                        .resizable()
                        .aspectRatio(contentMode: .fit)
                        .frame(width: 100, height: 100)
                        .scaleEffect(pulseScale)
                        .foregroundColor(pulseColor)
                }
                .onTapGesture {
                    handleTap()
                }
                
                // Status text
                VStack(spacing: 8) {
                    Text(isStable ? "Pulse Stabilized!" : "Sync Your Heartbeat")
                        .font(.title2)
                        .fontWeight(.medium)
                        .foregroundColor(pulseColor)
                    
                    Text("Sync Rate: \(getSyncRate())%")
                        .font(.headline)
                        .foregroundColor(ThriveTheme.textPrimary)
                }
                
                Spacer()
                
                // Progress indicator
                VStack(spacing: 8) {
                    Text("Time Remaining: \(gameDuration - time)s")
                        .font(.subheadline)
                        .foregroundColor(ThriveTheme.textSecondary)
                    
                    ProgressView(value: Double(time), total: Double(gameDuration))
                        .progressViewStyle(LinearProgressViewStyle(tint: pulseColor))
                        .scaleEffect(y: 2)
                }
                .padding(.horizontal, 32)
            }
        }
        .onAppear {
            startGame()
        }
        .onDisappear {
            stopGame()
        }
    }
    
    private func startGame() {
        startPulseCycle()
        startGameTimer()
    }
    
    private func startPulseCycle() {
        pulseTimer = Timer.scheduledTimer(withTimeInterval: 0.8, repeats: true) { _ in
            withAnimation(.easeInOut(duration: 0.8)) {
                if pulseScale == 1.0 {
                    pulseScale = 1.3
                } else {
                    pulseScale = 1.0
                }
                
                // Change color based on stability
                if isStable {
                    pulseColor = .green
                } else {
                    pulseColor = ThriveTheme.softPink
                }
            }
        }
    }
    
    private func startGameTimer() {
        gameTimer = Timer.scheduledTimer(withTimeInterval: 1.0, repeats: true) { _ in
            time += 1
            
            if time >= gameDuration {
                stopGame()
                onComplete()
            }
        }
    }
    
    private func handleTap() {
        totalTaps += 1
        
        // Check if tap is synchronized with pulse
        let isSynced = checkSync()
        if isSynced {
            syncCount += 1
            score += 30
            
            // Check for stability
            if syncCount >= 5 && !isStable {
                isStable = true
                score += 100
            }
        } else {
            score += 5
            // Reset stability if too many missed syncs
            if syncCount > 0 && totalTaps - syncCount > 3 {
                isStable = false
                syncCount = max(0, syncCount - 1)
            }
        }
    }
    
    private func checkSync() -> Bool {
        // Simple sync check - tap when heart is at peak
        return pulseScale > 1.15
    }
    
    private func getSyncRate() -> Int {
        guard totalTaps > 0 else { return 0 }
        return (syncCount * 100) / totalTaps
    }
    
    private func stopGame() {
        gameTimer?.invalidate()
        pulseTimer?.invalidate()
        gameTimer = nil
        pulseTimer = nil
    }
}

// MARK: - Pipe Clean Game
struct PipeCleanGameView: View {
    @Binding var score: Int
    @Binding var time: Int
    let onComplete: () -> Void
    
    @State private var heartPosition: CGPoint = CGPoint(x: 200, y: 400)
    @State private var fatBlocks: [FatBlock] = []
    @State private var gameTimer: Timer?
    @State private var blockSpawnTimer: Timer?
    @State private var gameDuration = 150 // 2.5 minutes
    @State private var clearedBlocks = 0
    
    struct FatBlock: Identifiable {
        let id = UUID()
        var position: CGPoint
        var velocity: CGPoint = CGPoint(x: 0, y: 2)
    }
    
    var body: some View {
        ZStack {
            LinearGradient(
                colors: [ThriveTheme.primaryRed.opacity(0.1), Color.red.opacity(0.1)],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
            .ignoresSafeArea()
            
            VStack {
                // Game area
                ZStack {
                    // Blood vessel background
                    Rectangle()
                        .fill(ThriveTheme.primaryRed.opacity(0.1))
                        .frame(width: 400, height: 500)
                        .overlay(
                            Rectangle()
                                .stroke(ThriveTheme.primaryRed.opacity(0.3), lineWidth: 4)
                        )
                    
                    // Heart cell
                    Image("strong-heart")
                        .resizable()
                        .aspectRatio(contentMode: .fit)
                        .frame(width: 50, height: 50)
                        .position(heartPosition)
                    
                    // Fat blocks
                    ForEach(fatBlocks) { block in
                        Rectangle()
                            .fill(Color.yellow.opacity(0.8))
                            .frame(width: 30, height: 30)
                            .position(block.position)
                    }
                }
                .frame(height: 500)
                .clipped()
                
                Spacer()
                
                // Control instructions
                VStack(spacing: 16) {
                    Text("Swipe to move the heart cell")
                        .font(.headline)
                        .foregroundColor(ThriveTheme.textPrimary)
                    
                    HStack(spacing: 20) {
                        Button("←") {
                            moveHeart(CGPoint(x: -30, y: 0))
                        }
                        .font(.title)
                        .foregroundColor(.white)
                        .frame(width: 60, height: 60)
                        .background(Circle().fill(ThriveTheme.primaryRed))
                        
                        Button("↑") {
                            moveHeart(CGPoint(x: 0, y: -30))
                        }
                        .font(.title)
                        .foregroundColor(.white)
                        .frame(width: 60, height: 60)
                        .background(Circle().fill(ThriveTheme.primaryRed))
                        
                        Button("↓") {
                            moveHeart(CGPoint(x: 0, y: 30))
                        }
                        .font(.title)
                        .foregroundColor(.white)
                        .frame(width: 60, height: 60)
                        .background(Circle().fill(ThriveTheme.primaryRed))
                        
                        Button("→") {
                            moveHeart(CGPoint(x: 30, y: 0))
                        }
                        .font(.title)
                        .foregroundColor(.white)
                        .frame(width: 60, height: 60)
                        .background(Circle().fill(ThriveTheme.primaryRed))
                    }
                }
                .padding(.bottom, 40)
                
                // Score display
                VStack(spacing: 8) {
                    Text("Cleared: \(clearedBlocks) fat blocks")
                        .font(.headline)
                        .foregroundColor(ThriveTheme.textPrimary)
                    
                    Text("Time Remaining: \(gameDuration - time)s")
                        .font(.subheadline)
                        .foregroundColor(ThriveTheme.textSecondary)
                }
                .padding(.bottom, 20)
            }
        }
        .onAppear {
            startGame()
        }
        .onDisappear {
            stopGame()
        }
    }
    
    private func startGame() {
        gameTimer = Timer.scheduledTimer(withTimeInterval: 1.0, repeats: true) { _ in
            time += 1
            
            // Move fat blocks (iterate in reverse to safely remove)
            for index in stride(from: fatBlocks.count - 1, through: 0, by: -1) {
                fatBlocks[index].position.y += fatBlocks[index].velocity.y
                
                // Check collision with heart
                let distance = sqrt(pow(fatBlocks[index].position.x - heartPosition.x, 2) + 
                                  pow(fatBlocks[index].position.y - heartPosition.y, 2))
                if distance < 40 {
                    // Collision - clear fat block
                    fatBlocks.remove(at: index)
                    clearedBlocks += 1
                    score += 50
                    continue
                }
                
                // Remove blocks that went off screen
                if fatBlocks[index].position.y > 550 {
                    fatBlocks.remove(at: index)
                }
            }
            
            if time >= gameDuration {
                stopGame()
                onComplete()
            }
        }
        
        blockSpawnTimer = Timer.scheduledTimer(withTimeInterval: 1.5, repeats: true) { _ in
            spawnFatBlock()
        }
    }
    
    private func spawnFatBlock() {
        let newBlock = FatBlock(
            position: CGPoint(x: CGFloat.random(in: 50...350), y: 50)
        )
        fatBlocks.append(newBlock)
    }
    
    private func moveHeart(_ delta: CGPoint) {
        let newPosition = CGPoint(
            x: heartPosition.x + delta.x,
            y: heartPosition.y + delta.y
        )
        
        // Keep heart within bounds
        if newPosition.x >= 25 && newPosition.x <= 375 && 
           newPosition.y >= 25 && newPosition.y <= 475 {
            heartPosition = newPosition
        }
    }
    
    private func stopGame() {
        gameTimer?.invalidate()
        blockSpawnTimer?.invalidate()
        gameTimer = nil
        blockSpawnTimer = nil
    }
}

// MARK: - Sweet Catcher Game
struct SweetCatcherGameView: View {
    @Binding var score: Int
    @Binding var time: Int
    let onComplete: () -> Void
    
    @State private var sweets: [SweetItem] = []
    @State private var gameTimer: Timer?
    @State private var spawnTimer: Timer?
    @State private var gameDuration = 90 // 90 seconds total
    @State private var collectedSweets = 0
    @State private var basketPosition = CGPoint(x: 200, y: 650)
    @State private var currentRound = 1
    @State private var targetMin = 10
    @State private var targetMax = 14
    @State private var spawnInterval: Double = 2.0
    @State private var gamePhase: GamePhase = .playing
    @State private var showResult = false
    
    enum GamePhase {
        case playing, gameOver, success
    }
    
    struct SweetItem: Identifiable {
        let id = UUID()
        var position: CGPoint
        var velocity: CGPoint
        var type: SweetType = .normal
        
        enum SweetType {
            case normal, interference
        }
    }
    
    var body: some View {
        ZStack {
            LinearGradient(
                colors: [ThriveTheme.lightBlue.opacity(0.3), ThriveTheme.softPink.opacity(0.2)],
                startPoint: .top,
                endPoint: .bottom
            )
            .ignoresSafeArea()
            
            // Falling sweets
            ForEach(sweets) { sweet in
                Text(sweet.type == .interference ? "🥤" : "🍬")
                    .font(.title)
                    .position(sweet.position)
                    .animation(.linear(duration: 0.1), value: sweet.position)
            }
            
            // Character with basket
            ZStack {
                Image("strong-heart")
                    .resizable()
                    .aspectRatio(contentMode: .fit)
                    .frame(width: 60, height: 60)
                    .position(basketPosition)
                
                // Basket
                RoundedRectangle(cornerRadius: 8)
                    .fill(ThriveTheme.softPink.opacity(0.8))
                    .frame(width: 80, height: 20)
                    .position(x: basketPosition.x, y: basketPosition.y + 25)
            }
            
            VStack {
                // Top UI
                VStack(spacing: 8) {
                    HStack {
                        Text("Round \(currentRound)")
                            .font(.headline)
                            .foregroundColor(ThriveTheme.textPrimary)
                        
                        Spacer()
                        
                        Text("Time: \(gameDuration - time)s")
                            .font(.headline)
                            .foregroundColor(ThriveTheme.textPrimary)
                    }
                    
                    // Target progress bar
                    VStack(spacing: 4) {
                        Text("Sugar Target: \(targetMin) - \(targetMax)")
                            .font(.subheadline)
                            .foregroundColor(ThriveTheme.textSecondary)
                        
                        ZStack(alignment: .leading) {
                            RoundedRectangle(cornerRadius: 4)
                                .fill(Color.gray.opacity(0.3))
                                .frame(height: 8)
                            
                            RoundedRectangle(cornerRadius: 4)
                                .fill(getSweetnessColor())
                                .frame(width: CGFloat(collectedSweets) / CGFloat(targetMax) * 300, height: 8)
                        }
                        .frame(width: 300)
                    }
                    
                    Text("Collected: \(collectedSweets)")
                        .font(.title2)
                        .fontWeight(.bold)
                        .foregroundColor(getSweetnessColor())
                }
                .padding()
                
                Spacer()
                
                // Sweetness meter
                VStack {
                    Text("Sweetness Level")
                        .font(.caption)
                        .foregroundColor(ThriveTheme.textSecondary)
                    
                    ZStack {
                        Circle()
                            .stroke(Color.gray.opacity(0.3), lineWidth: 8)
                            .frame(width: 80, height: 80)
                        
                        Circle()
                            .trim(from: 0, to: CGFloat(collectedSweets) / CGFloat(targetMax))
                            .stroke(getSweetnessColor(), style: StrokeStyle(lineWidth: 8, lineCap: .round))
                            .frame(width: 80, height: 80)
                            .rotationEffect(.degrees(-90))
                        
                        Text(getSweetnessStatus())
                            .font(.caption2)
                            .fontWeight(.bold)
                            .foregroundColor(getSweetnessColor())
                    }
                }
                .padding(.bottom, 100)
            }
            
            // Game result overlay
            if showResult {
                Color.black.opacity(0.7)
                    .ignoresSafeArea()
                
                VStack(spacing: 20) {
                    Text(getGameResult())
                        .font(.largeTitle)
                        .fontWeight(.bold)
                        .foregroundColor(.white)
                        .multilineTextAlignment(.center)
                    
                    Text(getResultMessage())
                        .font(.body)
                        .foregroundColor(.white)
                        .multilineTextAlignment(.center)
                        .padding(.horizontal)
                    
                    Button("Continue") {
                        if currentRound < 3 {
                            nextRound()
                        } else {
                            stopGame()
                            onComplete()
                        }
                    }
                    .font(.headline)
                    .foregroundColor(.white)
                    .padding()
                    .background(ThriveTheme.primaryRed)
                    .cornerRadius(12)
                }
                .padding()
            }
        }
        .gesture(
            DragGesture()
                .onChanged { value in
                    basketPosition.x = max(40, min(360, value.location.x))
                }
        )
        .onAppear {
            startGame()
        }
        .onDisappear {
            stopGame()
        }
    }
    
    private func startGame() {
        currentRound = 1
        setupRound()
        startSpawnTimer()
        startGameTimer()
    }
    
    private func setupRound() {
        switch currentRound {
        case 1:
            targetMin = 10
            targetMax = 14
            spawnInterval = 0.8
        case 2:
            targetMin = 15
            targetMax = 18
            spawnInterval = 0.6
        case 3:
            targetMin = 20
            targetMax = 23
            spawnInterval = 0.4
        default:
            break
        }
        collectedSweets = 0
        sweets.removeAll()
        showResult = false
    }
    
    private func startSpawnTimer() {
        spawnTimer = Timer.scheduledTimer(withTimeInterval: spawnInterval, repeats: true) { _ in
            spawnSweet()
        }
    }
    
    private func startGameTimer() {
        gameTimer = Timer.scheduledTimer(withTimeInterval: 1.0, repeats: true) { _ in
            time += 1
            
            // Update falling sweets (iterate in reverse to safely remove)
            for index in stride(from: sweets.count - 1, through: 0, by: -1) {
                sweets[index].position.y += sweets[index].velocity.y
                
                // Check collision with basket
                if sweets[index].position.y > basketPosition.y - 20 &&
                   sweets[index].position.y < basketPosition.y + 40 &&
                   abs(sweets[index].position.x - basketPosition.x) < 40 {
                    
                    collectedSweets += sweets[index].type == .interference ? 2 : 1
                    sweets.remove(at: index)
                    score += 10
                    
                    // Check if target exceeded
                    if collectedSweets > targetMax {
                        showResult = true
                        gamePhase = .gameOver
                        stopGame()
                    }
                    continue
                }
                
                // Remove sweets that fell off screen
                if sweets[index].position.y > 800 {
                    sweets.remove(at: index)
                }
            }
            
            // Check round completion
            if time >= gameDuration / 3 * currentRound {
                if collectedSweets >= targetMin && collectedSweets <= targetMax {
                    showResult = true
                    gamePhase = .success
                    score += 50
                } else if !showResult {
                    showResult = true
                    gamePhase = .gameOver
                }
                stopGame()
            }
        }
    }
    
    private func spawnSweet() {
        let isInterference = currentRound >= 2 && Bool.random() && Bool.random() // 25% chance in rounds 2-3
        
        // Random velocity for each sweet - creates varied falling speeds
        let randomSpeed = CGFloat.random(in: 12...25)
        
        let newSweet = SweetItem(
            position: CGPoint(
                x: CGFloat.random(in: 50...350),
                y: -50
            ),
            velocity: CGPoint(x: 0, y: randomSpeed),
            type: isInterference ? .interference : .normal
        )
        sweets.append(newSweet)
    }
    
    private func nextRound() {
        currentRound += 1
        setupRound()
        time = 0
        startSpawnTimer()
        startGameTimer()
    }
    
    private func getSweetnessColor() -> Color {
        if collectedSweets < targetMin {
            return Color.blue // Too little
        } else if collectedSweets <= targetMax {
            return Color.green // Perfect
        } else {
            return Color.red // Too much
        }
    }
    
    private func getSweetnessStatus() -> String {
        if collectedSweets < targetMin {
            return "Too Little"
        } else if collectedSweets <= targetMax {
            return "Perfect"
        } else {
            return "Too Much"
        }
    }
    
    private func getGameResult() -> String {
        switch gamePhase {
        case .success:
            return currentRound < 3 ? "Round \(currentRound) Complete!" : "All Rounds Complete!"
        case .gameOver:
            return "Round \(currentRound) Failed"
        default:
            return ""
        }
    }
    
    private func getResultMessage() -> String {
        switch gamePhase {
        case .success:
            return currentRound < 3 ? "Great job! Moving to next round." : "Congratulations! You completed all rounds!"
        case .gameOver:
            if collectedSweets > targetMax {
                return "You collected too much sugar! Try to stay within the target range."
            } else {
                return "You didn't collect enough sugar. Try again!"
            }
        default:
            return ""
        }
    }
    
    private func stopGame() {
        gameTimer?.invalidate()
        spawnTimer?.invalidate()
        gameTimer = nil
        spawnTimer = nil
    }
}

#Preview {
    GameView()
}
