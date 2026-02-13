//
//  SettingsViewModel.swift
//  WellnessSignalAtlas
//
//  Created by Simon Bakhanets on 14.02.2026.
//

import Foundation
import Combine

class SettingsViewModel: ObservableObject {
    @Published var settings: UserSettings
    @Published var showDeleteConfirmation = false
    
    private let persistenceService = DataPersistenceService.shared
    
    init() {
        settings = persistenceService.loadSettings()
    }
    
    func saveSettings() {
        persistenceService.saveSettings(settings)
    }
    
    func deleteAllData() {
        persistenceService.resetAllData()
    }
    
    func getDataStatistics() -> (symptoms: Int, goals: Int, posts: Int) {
        let symptoms = persistenceService.loadSymptoms().count
        let goals = persistenceService.loadGoals().count
        let posts = persistenceService.loadPosts().count
        return (symptoms, goals, posts)
    }
}
