//
//  MainTabView.swift
//  WellnessSignalAtlas
//
//  Created by Simon Bakhanets on 14.02.2026.
//

import SwiftUI

struct MainTabView: View {
    @State private var selectedTab = 0
    
    var body: some View {
        TabView(selection: $selectedTab) {
            // Symptom Tracker
            SymptomTrackerView()
                .tabItem {
                    Label("Tracker", systemImage: "heart.text.square")
                }
                .tag(0)
            
            // Health Insights
            HealthInsightsView()
                .tabItem {
                    Label("Insights", systemImage: "sparkles")
                }
                .tag(1)
            
            // Health Goals
            GoalsView()
                .tabItem {
                    Label("Goals", systemImage: "target")
                }
                .tag(2)
            
            // Community
            CommunityView()
                .tabItem {
                    Label("Community", systemImage: "bubble.left.and.bubble.right")
                }
                .tag(3)
            
            // Settings
            SettingsView()
                .tabItem {
                    Label("Settings", systemImage: "gearshape")
                }
                .tag(4)
        }
        .accentColor(Theme.primaryGreen)
    }
}
