//
//  UserSettings.swift
//  WellnessSignalAtlas
//
//  Created by Simon Bakhanets on 14.02.2026.
//

import Foundation

struct UserSettings: Codable, Equatable {
    var userName: String
    var preferredTheme: String
    
    init(userName: String = "User", preferredTheme: String = "system") {
        self.userName = userName
        self.preferredTheme = preferredTheme
    }
}
