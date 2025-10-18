//
//  MainTabView.swift
//  thrive-update
//
//  Created by Tina Jiang on 10/18/25.
//

import SwiftUI

struct MainTabView: View {
    @State private var selectedTab = 0
    @State private var showOnboarding = true
    
    var body: some View {
        ZStack {
            if showOnboarding {
                OnboardingView(onCompleted: {
                    withAnimation(.easeInOut(duration: 0.5)) {
                        showOnboarding = false
                    }
                })
            } else {
                TabView(selection: $selectedTab) {
                    HomeView()
                        .tabItem {
                            Image(systemName: selectedTab == 0 ? "house.fill" : "house")
                            Text("Home")
                        }
                        .tag(0)
                    
                    GameView()
                        .tabItem {
                            Image(systemName: selectedTab == 1 ? "gamecontroller.fill" : "gamecontroller")
                            Text("Game")
                        }
                        .tag(1)
                    
                    CommunityView()
                        .tabItem {
                            Image(systemName: selectedTab == 2 ? "person.3.fill" : "person.3")
                            Text("Community")
                        }
                        .tag(2)
                    
                    AICompanionView()
                        .tabItem {
                            Image(systemName: selectedTab == 3 ? "sparkles" : "sparkles")
                            Text("AI Assistant")
                        }
                        .tag(3)
                    
                    ProfileView()
                        .tabItem {
                            Image(systemName: selectedTab == 4 ? "person.fill" : "person")
                            Text("Profile")
                        }
                        .tag(4)
                }
                .accentColor(ThriveTheme.primaryRed)
                .onAppear {
                    // Customize tab bar appearance
                    let appearance = UITabBarAppearance()
                    appearance.configureWithOpaqueBackground()
                    appearance.backgroundColor = UIColor(ThriveTheme.backgroundColor)
                    appearance.shadowColor = UIColor.black.withAlphaComponent(0.1)
                    
                    // Selected state
                    appearance.stackedLayoutAppearance.selected.iconColor = UIColor(ThriveTheme.primaryRed)
                    appearance.stackedLayoutAppearance.selected.titleTextAttributes = [
                        .foregroundColor: UIColor(ThriveTheme.primaryRed)
                    ]
                    
                    // Unselected state
                    appearance.stackedLayoutAppearance.normal.iconColor = UIColor(ThriveTheme.textSecondary)
                    appearance.stackedLayoutAppearance.normal.titleTextAttributes = [
                        .foregroundColor: UIColor(ThriveTheme.textSecondary)
                    ]
                    
                    UITabBar.appearance().standardAppearance = appearance
                    UITabBar.appearance().scrollEdgeAppearance = appearance
                }
            }
        }
    }
}

#Preview {
    MainTabView()
}
