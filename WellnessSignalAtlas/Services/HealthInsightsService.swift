//
//  HealthInsightsService.swift
//  WellnessSignalAtlas
//
//  Created by Simon Bakhanets on 14.02.2026.
//

import Foundation

class HealthInsightsService {
    static let shared = HealthInsightsService()
    
    private init() {}
    
    func generateInsights(from symptoms: [Symptom]) -> [HealthInsight] {
        var insights: [HealthInsight] = []
        
        // Check for recent symptoms
        let recentSymptoms = symptoms.filter { symptom in
            Calendar.current.dateComponents([.day], from: symptom.date, to: Date()).day ?? 0 <= 7
        }
        
        if !recentSymptoms.isEmpty {
            let avgSeverity = recentSymptoms.reduce(0) { $0 + $1.severity } / recentSymptoms.count
            
            if avgSeverity >= 7 {
                insights.append(HealthInsight(
                    title: "High Severity Alert",
                    description: "Your recent symptoms have high severity scores. Consider consulting a healthcare professional.",
                    type: .warning,
                    date: Date()
                ))
            }
        }
        
        // Check for patterns
        let categoryGroups = Dictionary(grouping: symptoms, by: { $0.category })
        for (category, categorySymptoms) in categoryGroups {
            if categorySymptoms.count >= 5 {
                insights.append(HealthInsight(
                    title: "Pattern Detected",
                    description: "You've logged \(categorySymptoms.count) \(category.rawValue.lowercased()) symptoms. Consider tracking related factors.",
                    type: .info,
                    date: Date()
                ))
            }
        }
        
        // Check for consistent tracking
        let trackingDays = Set(symptoms.map { Calendar.current.startOfDay(for: $0.date) }).count
        if trackingDays >= 7 {
            insights.append(HealthInsight(
                title: "Great Progress!",
                description: "You've been tracking symptoms for \(trackingDays) days. Keep up the good work!",
                type: .success,
                date: Date()
            ))
        }
        
        // General health tips
        if insights.isEmpty {
            insights.append(HealthInsight(
                title: "Stay Healthy",
                description: "Regular tracking helps identify patterns. Log symptoms daily for better insights.",
                type: .info,
                date: Date()
            ))
        }
        
        return insights
    }
    
    func getRecommendations(for symptoms: [Symptom]) -> [String] {
        var recommendations: [String] = []
        
        let categoryGroups = Dictionary(grouping: symptoms, by: { $0.category })
        
        for (category, _) in categoryGroups {
            switch category {
            case .sleep:
                recommendations.append("Maintain a consistent sleep schedule")
            case .digestive:
                recommendations.append("Stay hydrated and eat fiber-rich foods")
            case .mental:
                recommendations.append("Practice mindfulness and stress management")
            case .respiratory:
                recommendations.append("Ensure good air quality in your environment")
            case .pain:
                recommendations.append("Consider gentle stretching exercises")
            case .physical:
                recommendations.append("Balance activity with rest periods")
            case .other:
                recommendations.append("Keep detailed notes about triggers")
            }
        }
        
        if recommendations.isEmpty {
            recommendations.append("Start tracking symptoms to get personalized recommendations")
        }
        
        return Array(Set(recommendations))
    }
}

struct HealthInsight: Identifiable, Equatable {
    let id = UUID()
    let title: String
    let description: String
    let type: InsightType
    let date: Date
}

enum InsightType {
    case success
    case warning
    case info
    
    var icon: String {
        switch self {
        case .success: return "checkmark.circle.fill"
        case .warning: return "exclamationmark.triangle.fill"
        case .info: return "info.circle.fill"
        }
    }
}
