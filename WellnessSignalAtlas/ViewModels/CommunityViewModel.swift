//
//  CommunityViewModel.swift
//  WellnessSignalAtlas
//
//  Created by Simon Bakhanets on 14.02.2026.
//

import Foundation
import Combine

class CommunityViewModel: ObservableObject {
    @Published var posts: [CommunityPost] = []
    @Published var selectedCategory: PostCategory?
    
    private let persistenceService = DataPersistenceService.shared
    
    init() {
        loadPosts()
        if posts.isEmpty {
            loadSamplePosts()
        }
    }
    
    func loadPosts() {
        posts = persistenceService.loadPosts()
    }
    
    func addPost(_ post: CommunityPost) {
        posts.insert(post, at: 0)
        savePosts()
    }
    
    func deletePost(_ post: CommunityPost) {
        posts.removeAll { $0.id == post.id }
        savePosts()
    }
    
    func likePost(_ post: CommunityPost) {
        if let index = posts.firstIndex(where: { $0.id == post.id }) {
            posts[index].likes += 1
            savePosts()
        }
    }
    
    func addReply(to post: CommunityPost, reply: Reply) {
        if let index = posts.firstIndex(where: { $0.id == post.id }) {
            posts[index].replies.append(reply)
            savePosts()
        }
    }
    
    private func savePosts() {
        persistenceService.savePosts(posts)
    }
    
    func filteredPosts() -> [CommunityPost] {
        if let category = selectedCategory {
            return posts.filter { $0.category == category }
        }
        return posts
    }
    
    private func loadSamplePosts() {
        let samplePosts = [
            CommunityPost(
                authorName: "Sarah M.",
                content: "Just wanted to share that tracking my symptoms helped me identify a pattern with my diet. Turns out I'm sensitive to dairy! 🎉",
                date: Date().addingTimeInterval(-86400 * 2),
                category: .success,
                likes: 12,
                replies: [
                    Reply(authorName: "John D.", content: "That's awesome! Glad you found what was causing it.", date: Date().addingTimeInterval(-86400))
                ]
            ),
            CommunityPost(
                authorName: "Mike R.",
                content: "Does anyone have tips for managing stress-related headaches? I've been tracking them and they seem to coincide with work deadlines.",
                date: Date().addingTimeInterval(-86400 * 3),
                category: .questions,
                likes: 8,
                replies: [
                    Reply(authorName: "Emma L.", content: "Try meditation apps! They really helped me.", date: Date().addingTimeInterval(-86400 * 2))
                ]
            ),
            CommunityPost(
                authorName: "Lisa K.",
                content: "Reminder: Stay hydrated! I noticed a huge improvement in my energy levels after increasing my water intake. 💧",
                date: Date().addingTimeInterval(-86400 * 5),
                category: .tips,
                likes: 15
            )
        ]
        
        posts = samplePosts
        savePosts()
    }
}
