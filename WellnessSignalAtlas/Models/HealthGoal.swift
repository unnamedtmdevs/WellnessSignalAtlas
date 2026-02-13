//
//  HealthGoal.swift
//  WellnessSignalAtlas
//
//  Created by Simon Bakhanets on 14.02.2026.
//

import Foundation

struct HealthGoal: Identifiable, Codable, Equatable {
    var id = UUID()
    var title: String
    var description: String
    var targetValue: Int
    var currentValue: Int
    var startDate: Date
    var targetDate: Date
    var isCompleted: Bool
    var category: GoalCategory
    
    init(id: UUID = UUID(), title: String, description: String, targetValue: Int, currentValue: Int = 0, startDate: Date = Date(), targetDate: Date, isCompleted: Bool = false, category: GoalCategory = .general) {
        self.id = id
        self.title = title
        self.description = description
        self.targetValue = targetValue
        self.currentValue = currentValue
        self.startDate = startDate
        self.targetDate = targetDate
        self.isCompleted = isCompleted
        self.category = category
    }
    
    var progress: Double {
        guard targetValue > 0 else { return 0 }
        return min(Double(currentValue) / Double(targetValue), 1.0)
    }
}

enum GoalCategory: String, Codable, CaseIterable {
    case exercise = "Exercise"
    case nutrition = "Nutrition"
    case sleep = "Sleep"
    case hydration = "Hydration"
    case mindfulness = "Mindfulness"
    case general = "General"
    
    var icon: String {
        switch self {
        case .exercise: return "figure.run"
        case .nutrition: return "leaf"
        case .sleep: return "bed.double"
        case .hydration: return "drop"
        case .mindfulness: return "brain"
        case .general: return "target"
        }
    }
}
