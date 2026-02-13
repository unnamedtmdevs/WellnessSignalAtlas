//
//  GoalsViewModel.swift
//  WellnessSignalAtlas
//
//  Created by Simon Bakhanets on 14.02.2026.
//

import Foundation
import Combine

class GoalsViewModel: ObservableObject {
    @Published var goals: [HealthGoal] = []
    @Published var badges: [Badge] = []
    
    private let persistenceService = DataPersistenceService.shared
    
    init() {
        loadGoals()
        loadBadges()
    }
    
    func loadGoals() {
        goals = persistenceService.loadGoals()
    }
    
    func loadBadges() {
        badges = persistenceService.loadBadges()
        checkBadgeUnlocks()
    }
    
    func addGoal(_ goal: HealthGoal) {
        goals.append(goal)
        saveGoals()
    }
    
    func updateGoal(_ goal: HealthGoal) {
        if let index = goals.firstIndex(where: { $0.id == goal.id }) {
            goals[index] = goal
            saveGoals()
            checkBadgeUnlocks()
        }
    }
    
    func deleteGoal(_ goal: HealthGoal) {
        goals.removeAll { $0.id == goal.id }
        saveGoals()
    }
    
    func incrementGoalProgress(_ goal: HealthGoal, by value: Int = 1) {
        if let index = goals.firstIndex(where: { $0.id == goal.id }) {
            goals[index].currentValue += value
            if goals[index].currentValue >= goals[index].targetValue {
                goals[index].isCompleted = true
            }
            saveGoals()
            checkBadgeUnlocks()
        }
    }
    
    private func saveGoals() {
        persistenceService.saveGoals(goals)
    }
    
    private func saveBadges() {
        persistenceService.saveBadges(badges)
    }
    
    private func checkBadgeUnlocks() {
        let completedGoalsCount = goals.filter { $0.isCompleted }.count
        let symptomsCount = persistenceService.loadSymptoms().count
        let postsCount = persistenceService.loadPosts().count
        
        // Check each badge
        for i in 0..<badges.count {
            if !badges[i].isUnlocked {
                var shouldUnlock = false
                
                switch badges[i].title {
                case "First Step":
                    shouldUnlock = symptomsCount >= 1
                case "Week Warrior":
                    let symptoms = persistenceService.loadSymptoms()
                    let uniqueDays = Set(symptoms.map { Calendar.current.startOfDay(for: $0.date) })
                    shouldUnlock = uniqueDays.count >= 7
                case "Goal Getter":
                    shouldUnlock = completedGoalsCount >= 1
                case "Community Helper":
                    shouldUnlock = postsCount >= 1
                case "Wellness Master":
                    shouldUnlock = completedGoalsCount >= 10
                case "Consistency King":
                    let symptoms = persistenceService.loadSymptoms()
                    let uniqueDays = Set(symptoms.map { Calendar.current.startOfDay(for: $0.date) })
                    shouldUnlock = uniqueDays.count >= 30
                default:
                    break
                }
                
                if shouldUnlock {
                    badges[i].isUnlocked = true
                    badges[i].unlockedDate = Date()
                }
            }
        }
        
        saveBadges()
    }
    
    func getActiveGoals() -> [HealthGoal] {
        goals.filter { !$0.isCompleted }
    }
    
    func getCompletedGoals() -> [HealthGoal] {
        goals.filter { $0.isCompleted }
    }
    
    func getUnlockedBadges() -> [Badge] {
        badges.filter { $0.isUnlocked }
    }
}
