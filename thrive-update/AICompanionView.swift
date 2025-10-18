//
//  AICompanionView.swift
//  thrive-update
//
//  Created by Tina Jiang on 10/18/25.
//

import SwiftUI

struct AICompanionView: View {
    @State private var messageText = ""
    @State private var messages: [ChatMessage] = [
        ChatMessage(text: "Hello! I'm your AI wellness companion. How can I help you today?", isUser: false, timestamp: Date()),
        ChatMessage(text: "How are you feeling today?", isUser: false, timestamp: Date())
    ]
    @State private var showingQuickActions = true
    
    let quickActions = [
        QuickAction(title: "Exercise Tips", icon: "figure.walk", color: ThriveTheme.primaryRed),
        QuickAction(title: "Sleep Advice", icon: "moon.fill", color: ThriveTheme.deepBlue),
        QuickAction(title: "Nutrition Guide", icon: "leaf.fill", color: ThriveTheme.lightBlue),
        QuickAction(title: "Stress Management", icon: "brain.head.profile", color: ThriveTheme.softPink)
    ]
    
    var body: some View {
        NavigationView {
            ZStack {
                ThriveTheme.backgroundGradient
                    .ignoresSafeArea()
                
                VStack(spacing: 0) {
                    // AI assistant header
                    AIHeaderView()
                    
                    // Chat messages area
                    ScrollViewReader { proxy in
                        ScrollView {
                            LazyVStack(spacing: 12) {
                                ForEach(messages) { message in
                                    ChatBubble(message: message)
                                        .id(message.id)
                                }
                                
                                if showingQuickActions {
                                    QuickActionsView(quickActions: quickActions) { action in
                                        sendQuickMessage(action.title)
                                    }
                                }
                            }
                            .padding(.horizontal, 16)
                            .padding(.vertical, 12)
                        }
                        .onChange(of: messages.count) { _ in
                            if let lastMessage = messages.last {
                                withAnimation(.easeInOut(duration: 0.3)) {
                                    proxy.scrollTo(lastMessage.id, anchor: .bottom)
                                }
                            }
                        }
                    }
                    
                    // Input area
                    MessageInputView(messageText: $messageText) {
                        sendMessage()
                    }
                }
            }
            .navigationBarHidden(true)
        }
    }
    
    private func sendMessage() {
        guard !messageText.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty else { return }
        
        let userMessage = ChatMessage(text: messageText, isUser: true, timestamp: Date())
        messages.append(userMessage)
        
        // Clear input field
        messageText = ""
        showingQuickActions = false
        
        // Simulate AI response
        DispatchQueue.main.asyncAfter(deadline: .now() + 1.0) {
            let aiResponse = generateAIResponse(for: userMessage.text)
            let aiMessage = ChatMessage(text: aiResponse, isUser: false, timestamp: Date())
            messages.append(aiMessage)
        }
    }
    
    private func sendQuickMessage(_ action: String) {
        let userMessage = ChatMessage(text: "Tips about \(action)", isUser: true, timestamp: Date())
        messages.append(userMessage)
        showingQuickActions = false
        
        // Simulate AI response
        DispatchQueue.main.asyncAfter(deadline: .now() + 1.0) {
            let aiResponse = generateQuickResponse(for: action)
            let aiMessage = ChatMessage(text: aiResponse, isUser: false, timestamp: Date())
            messages.append(aiMessage)
        }
    }
    
    private func generateAIResponse(for input: String) -> String {
        // Simple simulated response logic
        let responses = [
            "That's a great question! Let me provide some suggestions.",
            "I understand your concerns. Based on your health data, I recommend...",
            "It sounds like you're heading in the right direction! Keep it up.",
            "This is indeed important. Let's create a plan together."
        ]
        return responses.randomElement() ?? "I'm happy to help!"
    }
    
    private func generateQuickResponse(for action: String) -> String {
        switch action {
        case "Exercise Tips":
            return "Based on your progress today, I recommend doing 15 minutes of morning stretching. This can help boost your energy levels and improve blood circulation."
        case "Sleep Advice":
            return "To improve sleep quality, try avoiding electronic devices 1 hour before bed and practice 5 minutes of deep breathing exercises."
        case "Nutrition Guide":
            return "Remember to stay hydrated today! I recommend including vegetables and protein in each meal to maintain stable blood sugar levels."
        case "Stress Management":
            return "If you're feeling stressed, try the 3-4-5 breathing technique: inhale for 3 seconds, hold for 4 seconds, exhale for 5 seconds. Repeat a few times."
        default:
            return "I'm happy to provide more information!"
        }
    }
}

struct ChatMessage: Identifiable {
    let id = UUID()
    let text: String
    let isUser: Bool
    let timestamp: Date
}

struct AIHeaderView: View {
    var body: some View {
            VStack(spacing: 16) {
                HStack {
                    VStack(alignment: .leading, spacing: 4) {
                        Text("AI Wellness Companion")
                            .font(.title2)
                            .fontWeight(.bold)
                            .foregroundColor(ThriveTheme.textPrimary)
                        
                        Text("Your personal wellness advisor")
                            .font(.subheadline)
                            .foregroundColor(ThriveTheme.textSecondary)
                    }
                    
                    Spacer()
                    
                    // AI avatar
                    ZStack {
                        Circle()
                            .fill(ThriveTheme.primaryGradient)
                            .frame(width: 50, height: 50)
                        
                        Image(systemName: "sparkles")
                            .font(.title3)
                            .foregroundColor(.white)
                    }
                }
            
            // Status indicator
            HStack {
                Circle()
                    .fill(ThriveTheme.lightBlue)
                    .frame(width: 8, height: 8)
                
                Text("Online")
                    .font(.caption)
                    .foregroundColor(ThriveTheme.textSecondary)
                
                Spacer()
            }
        }
        .padding(.horizontal, 16)
        .padding(.top, 8)
        .background(ThriveTheme.backgroundColor)
    }
}

struct ChatBubble: View {
    let message: ChatMessage
    
    var body: some View {
        HStack {
            if message.isUser {
                Spacer()
                
                VStack(alignment: .trailing, spacing: 4) {
                    Text(message.text)
                        .font(.body)
                        .foregroundColor(.white)
                        .padding(.horizontal, 16)
                        .padding(.vertical, 12)
                        .background(
                            RoundedRectangle(cornerRadius: 20)
                                .fill(ThriveTheme.primaryRed)
                        )
                    
                    Text(formatTime(message.timestamp))
                        .font(.caption2)
                        .foregroundColor(ThriveTheme.textSecondary)
                }
                .frame(maxWidth: UIScreen.main.bounds.width * 0.7, alignment: .trailing)
            } else {
                HStack(alignment: .top, spacing: 12) {
                    // AI avatar
                    ZStack {
                        Circle()
                            .fill(ThriveTheme.primaryGradient)
                            .frame(width: 32, height: 32)
                        
                        Image(systemName: "sparkles")
                            .font(.caption)
                            .foregroundColor(.white)
                    }
                    
                    VStack(alignment: .leading, spacing: 4) {
                        Text(message.text)
                            .font(.body)
                            .foregroundColor(ThriveTheme.textPrimary)
                            .padding(.horizontal, 16)
                            .padding(.vertical, 12)
                            .background(
                                RoundedRectangle(cornerRadius: 20)
                                    .fill(ThriveTheme.cardBackground)
                            )
                        
                        Text(formatTime(message.timestamp))
                            .font(.caption2)
                            .foregroundColor(ThriveTheme.textSecondary)
                    }
                    .frame(maxWidth: UIScreen.main.bounds.width * 0.7, alignment: .leading)
                }
                
                Spacer()
            }
        }
    }
    
    private func formatTime(_ date: Date) -> String {
        let formatter = DateFormatter()
        formatter.dateFormat = "HH:mm"
        return formatter.string(from: date)
    }
}

struct QuickAction: Identifiable {
    let id = UUID()
    let title: String
    let icon: String
    let color: Color
}

struct QuickActionsView: View {
    let quickActions: [QuickAction]
    let onActionTap: (QuickAction) -> Void
    
    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text("Quick Actions")
                .font(.headline)
                .fontWeight(.medium)
                .foregroundColor(ThriveTheme.textPrimary)
            
            LazyVGrid(columns: Array(repeating: GridItem(.flexible()), count: 2), spacing: 12) {
                ForEach(quickActions) { action in
                    QuickActionCard(action: action, onTap: {
                        onActionTap(action)
                    })
                }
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

struct QuickActionCard: View {
    let action: QuickAction
    let onTap: () -> Void
    
    var body: some View {
        Button(action: onTap) {
            VStack(spacing: 12) {
                ZStack {
                    Circle()
                        .fill(action.color.opacity(0.1))
                        .frame(width: 50, height: 50)
                    
                    Image(systemName: action.icon)
                        .font(.title3)
                        .foregroundColor(action.color)
                }
                
                Text(action.title)
                    .font(.caption)
                    .fontWeight(.medium)
                    .foregroundColor(ThriveTheme.textPrimary)
                    .multilineTextAlignment(.center)
            }
            .padding(12)
            .background(
                RoundedRectangle(cornerRadius: 12)
                    .fill(ThriveTheme.backgroundColor)
            )
        }
        .buttonStyle(PlainButtonStyle())
    }
}

struct MessageInputView: View {
    @Binding var messageText: String
    let onSend: () -> Void
    
    var body: some View {
        HStack(spacing: 12) {
            TextField("Type a message...", text: $messageText)
                .textFieldStyle(PlainTextFieldStyle())
                .padding(.horizontal, 16)
                .padding(.vertical, 12)
                .background(
                    RoundedRectangle(cornerRadius: 20)
                        .fill(ThriveTheme.cardBackground)
                )
            
            Button(action: onSend) {
                ZStack {
                    Circle()
                        .fill(messageText.isEmpty ? Color.gray.opacity(0.3) : ThriveTheme.primaryRed)
                        .frame(width: 40, height: 40)
                    
                    Image(systemName: "arrow.up")
                        .font(.headline)
                        .foregroundColor(.white)
                }
            }
            .disabled(messageText.isEmpty)
        }
        .padding(.horizontal, 16)
        .padding(.vertical, 12)
        .background(ThriveTheme.backgroundColor)
    }
}

#Preview {
    AICompanionView()
}
