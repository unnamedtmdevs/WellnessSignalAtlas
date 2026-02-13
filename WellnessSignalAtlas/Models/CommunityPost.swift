//
//  CommunityPost.swift
//  WellnessSignalAtlas
//
//  Created by Simon Bakhanets on 14.02.2026.
//

import Foundation

struct CommunityPost: Identifiable, Codable, Equatable {
    var id = UUID()
    var authorName: String
    var content: String
    var date: Date
    var category: PostCategory
    var likes: Int
    var replies: [Reply]
    
    init(id: UUID = UUID(), authorName: String, content: String, date: Date = Date(), category: PostCategory = .general, likes: Int = 0, replies: [Reply] = []) {
        self.id = id
        self.authorName = authorName
        self.content = content
        self.date = date
        self.category = category
        self.likes = likes
        self.replies = replies
    }
}

struct Reply: Identifiable, Codable, Equatable {
    var id = UUID()
    var authorName: String
    var content: String
    var date: Date
    
    init(id: UUID = UUID(), authorName: String, content: String, date: Date = Date()) {
        self.id = id
        self.authorName = authorName
        self.content = content
        self.date = date
    }
}

enum PostCategory: String, Codable, CaseIterable {
    case general = "General"
    case tips = "Tips & Advice"
    case success = "Success Stories"
    case questions = "Questions"
    case support = "Support"
    
    var icon: String {
        switch self {
        case .general: return "bubble.left.and.bubble.right"
        case .tips: return "lightbulb"
        case .success: return "star"
        case .questions: return "questionmark.circle"
        case .support: return "heart"
        }
    }
}
