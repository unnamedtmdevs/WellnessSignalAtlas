//
//  Badge.swift
//  WellnessSignalAtlas
//
//  Created by Simon Bakhanets on 14.02.2026.
//

import Foundation

struct Badge: Identifiable, Codable, Equatable {
    var id = UUID()
    var title: String
    var description: String
    var icon: String
    var isUnlocked: Bool
    var unlockedDate: Date?
    var requirement: String
    
    init(id: UUID = UUID(), title: String, description: String, icon: String, isUnlocked: Bool = false, unlockedDate: Date? = nil, requirement: String) {
        self.id = id
        self.title = title
        self.description = description
        self.icon = icon
        self.isUnlocked = isUnlocked
        self.unlockedDate = unlockedDate
        self.requirement = requirement
    }
    
    static let allBadges: [Badge] = [
        Badge(title: "First Step", description: "Log your first symptom", icon: "1.circle.fill", requirement: "Log 1 symptom"),
        Badge(title: "Week Warrior", description: "Track symptoms for 7 days", icon: "7.circle.fill", requirement: "Log symptoms for 7 days"),
        Badge(title: "Goal Getter", description: "Complete your first health goal", icon: "star.fill", requirement: "Complete 1 goal"),
        Badge(title: "Community Helper", description: "Share your first community post", icon: "bubble.left.and.bubble.right.fill", requirement: "Create 1 post"),
        Badge(title: "Wellness Master", description: "Complete 10 health goals", icon: "crown.fill", requirement: "Complete 10 goals"),
        Badge(title: "Consistency King", description: "Track symptoms for 30 days", icon: "flame.fill", requirement: "Log symptoms for 30 days")
    ]
}
