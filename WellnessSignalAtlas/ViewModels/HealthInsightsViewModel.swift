//
//  HealthInsightsViewModel.swift
//  WellnessSignalAtlas
//
//  Created by Simon Bakhanets on 14.02.2026.
//

import Foundation
import Combine

class HealthInsightsViewModel: ObservableObject {
    @Published var insights: [HealthInsight] = []
    @Published var recommendations: [String] = []
    
    private let insightsService = HealthInsightsService.shared
    private let persistenceService = DataPersistenceService.shared
    
    init() {
        loadInsights()
    }
    
    func loadInsights() {
        let symptoms = persistenceService.loadSymptoms()
        insights = insightsService.generateInsights(from: symptoms)
        recommendations = insightsService.getRecommendations(for: symptoms)
    }
    
    func refresh() {
        loadInsights()
    }
}
