//
//  Symptom.swift
//  WellnessSignalAtlas
//
//  Created by Simon Bakhanets on 14.02.2026.
//

import Foundation

struct Symptom: Identifiable, Codable, Equatable {
    var id = UUID()
    var name: String
    var severity: Int // 1-10 scale
    var date: Date
    var notes: String
    var category: SymptomCategory
    
    init(id: UUID = UUID(), name: String, severity: Int, date: Date = Date(), notes: String = "", category: SymptomCategory = .other) {
        self.id = id
        self.name = name
        self.severity = severity
        self.date = date
        self.notes = notes
        self.category = category
    }
}

enum SymptomCategory: String, Codable, CaseIterable {
    case physical = "Physical"
    case mental = "Mental"
    case digestive = "Digestive"
    case respiratory = "Respiratory"
    case pain = "Pain"
    case sleep = "Sleep"
    case other = "Other"
    
    var icon: String {
        switch self {
        case .physical: return "figure.walk"
        case .mental: return "brain.head.profile"
        case .digestive: return "staroflife.circle"
        case .respiratory: return "lungs"
        case .pain: return "bandage"
        case .sleep: return "moon.zzz"
        case .other: return "heart.text.square"
        }
    }
}
