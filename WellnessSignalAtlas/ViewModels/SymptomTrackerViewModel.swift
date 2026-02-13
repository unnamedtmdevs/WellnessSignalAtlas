//
//  SymptomTrackerViewModel.swift
//  WellnessSignalAtlas
//
//  Created by Simon Bakhanets on 14.02.2026.
//

import Foundation
import Combine

class SymptomTrackerViewModel: ObservableObject {
    @Published var symptoms: [Symptom] = []
    @Published var showingAddSymptom = false
    
    private let persistenceService = DataPersistenceService.shared
    
    init() {
        loadSymptoms()
    }
    
    func loadSymptoms() {
        symptoms = persistenceService.loadSymptoms()
    }
    
    func addSymptom(_ symptom: Symptom) {
        symptoms.append(symptom)
        saveSymptoms()
    }
    
    func deleteSymptom(_ symptom: Symptom) {
        symptoms.removeAll { $0.id == symptom.id }
        saveSymptoms()
    }
    
    func updateSymptom(_ symptom: Symptom) {
        if let index = symptoms.firstIndex(where: { $0.id == symptom.id }) {
            symptoms[index] = symptom
            saveSymptoms()
        }
    }
    
    private func saveSymptoms() {
        persistenceService.saveSymptoms(symptoms)
    }
    
    func getSymptomsForLastWeek() -> [Symptom] {
        let weekAgo = Calendar.current.date(byAdding: .day, value: -7, to: Date()) ?? Date()
        return symptoms.filter { $0.date >= weekAgo }
    }
    
    func getSymptomsByCategory() -> [(category: SymptomCategory, count: Int)] {
        let grouped = Dictionary(grouping: symptoms, by: { $0.category })
        return grouped.map { (category: $0.key, count: $0.value.count) }
            .sorted { $0.count > $1.count }
    }
    
    func getAverageSeverity() -> Double {
        guard !symptoms.isEmpty else { return 0 }
        let total = symptoms.reduce(0) { $0 + $1.severity }
        return Double(total) / Double(symptoms.count)
    }
}
