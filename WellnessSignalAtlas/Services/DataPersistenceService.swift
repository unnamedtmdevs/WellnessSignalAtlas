//
//  DataPersistenceService.swift
//  WellnessSignalAtlas
//
//  Created by Simon Bakhanets on 14.02.2026.
//

import Foundation

class DataPersistenceService {
    static let shared = DataPersistenceService()
    
    private let symptomsKey = "saved_symptoms"
    private let goalsKey = "saved_goals"
    private let postsKey = "saved_posts"
    private let badgesKey = "saved_badges"
    private let settingsKey = "user_settings"
    
    private init() {}
    
    // MARK: - Symptoms
    func saveSymptoms(_ symptoms: [Symptom]) {
        if let encoded = try? JSONEncoder().encode(symptoms) {
            UserDefaults.standard.set(encoded, forKey: symptomsKey)
        }
    }
    
    func loadSymptoms() -> [Symptom] {
        guard let data = UserDefaults.standard.data(forKey: symptomsKey),
              let symptoms = try? JSONDecoder().decode([Symptom].self, from: data) else {
            return []
        }
        return symptoms
    }
    
    // MARK: - Goals
    func saveGoals(_ goals: [HealthGoal]) {
        if let encoded = try? JSONEncoder().encode(goals) {
            UserDefaults.standard.set(encoded, forKey: goalsKey)
        }
    }
    
    func loadGoals() -> [HealthGoal] {
        guard let data = UserDefaults.standard.data(forKey: goalsKey),
              let goals = try? JSONDecoder().decode([HealthGoal].self, from: data) else {
            return []
        }
        return goals
    }
    
    // MARK: - Community Posts
    func savePosts(_ posts: [CommunityPost]) {
        if let encoded = try? JSONEncoder().encode(posts) {
            UserDefaults.standard.set(encoded, forKey: postsKey)
        }
    }
    
    func loadPosts() -> [CommunityPost] {
        guard let data = UserDefaults.standard.data(forKey: postsKey),
              let posts = try? JSONDecoder().decode([CommunityPost].self, from: data) else {
            return []
        }
        return posts
    }
    
    // MARK: - Badges
    func saveBadges(_ badges: [Badge]) {
        if let encoded = try? JSONEncoder().encode(badges) {
            UserDefaults.standard.set(encoded, forKey: badgesKey)
        }
    }
    
    func loadBadges() -> [Badge] {
        guard let data = UserDefaults.standard.data(forKey: badgesKey),
              let badges = try? JSONDecoder().decode([Badge].self, from: data) else {
            return Badge.allBadges
        }
        return badges
    }
    
    // MARK: - Settings
    func saveSettings(_ settings: UserSettings) {
        if let encoded = try? JSONEncoder().encode(settings) {
            UserDefaults.standard.set(encoded, forKey: settingsKey)
        }
    }
    
    func loadSettings() -> UserSettings {
        guard let data = UserDefaults.standard.data(forKey: settingsKey),
              let settings = try? JSONDecoder().decode(UserSettings.self, from: data) else {
            return UserSettings()
        }
        return settings
    }
    
    // MARK: - Reset All Data
    func resetAllData() {
        UserDefaults.standard.removeObject(forKey: symptomsKey)
        UserDefaults.standard.removeObject(forKey: goalsKey)
        UserDefaults.standard.removeObject(forKey: postsKey)
        UserDefaults.standard.removeObject(forKey: badgesKey)
        UserDefaults.standard.removeObject(forKey: settingsKey)
    }
}
