//
//  PostDetailView.swift
//  WellnessSignalAtlas
//
//  Created by Simon Bakhanets on 14.02.2026.
//

import SwiftUI

struct PostDetailView: View {
    @Environment(\.presentationMode) var presentationMode
    let post: CommunityPost
    let onAddReply: (Reply) -> Void
    
    @State private var replyText = ""
    @State private var replyAuthorName = "Anonymous"
    
    var body: some View {
        NavigationView {
            ZStack {
                Theme.backgroundColor.ignoresSafeArea()
                
                VStack(spacing: 0) {
                    ScrollView {
                        VStack(alignment: .leading, spacing: Theme.spacing16) {
                            // Original Post
                            VStack(alignment: .leading, spacing: Theme.spacing12) {
                                HStack {
                                    Image(systemName: "person.circle.fill")
                                        .font(.title2)
                                        .foregroundColor(Theme.primaryGreen)
                                    
                                    VStack(alignment: .leading, spacing: 2) {
                                        Text(post.authorName)
                                            .font(Theme.headline())
                                            .foregroundColor(Theme.textPrimary)
                                        
                                        Text(post.date, style: .date)
                                            .font(Theme.caption())
                                            .foregroundColor(Theme.textSecondary)
                                    }
                                    
                                    Spacer()
                                }
                                
                                Text(post.content)
                                    .font(Theme.body())
                                    .foregroundColor(Theme.textPrimary)
                                    .fixedSize(horizontal: false, vertical: true)
                                
                                HStack {
                                    Image(systemName: "heart.fill")
                                        .foregroundColor(Theme.errorRed)
                                    Text("\(post.likes) likes")
                                        .font(Theme.subheadline())
                                        .foregroundColor(Theme.textSecondary)
                                }
                            }
                            .padding(Theme.spacing16)
                            .background(Theme.cardBackground)
                            .cornerRadius(Theme.cornerRadiusMedium)
                            
                            // Replies Section
                            if !post.replies.isEmpty {
                                VStack(alignment: .leading, spacing: Theme.spacing12) {
                                    Text("Replies (\(post.replies.count))")
                                        .font(Theme.headline())
                                        .foregroundColor(Theme.textPrimary)
                                    
                                    ForEach(post.replies) { reply in
                                        ReplyCard(reply: reply)
                                    }
                                }
                            }
                        }
                        .padding(Theme.spacing16)
                    }
                    
                    // Reply Input
                    replyInputSection
                }
            }
            .navigationTitle("Post Details")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .navigationBarLeading) {
                    Button("Close") {
                        presentationMode.wrappedValue.dismiss()
                    }
                }
            }
        }
    }
    
    private var replyInputSection: some View {
        VStack(spacing: Theme.spacing8) {
            Divider()
            
            HStack(spacing: Theme.spacing8) {
                TextField("Your reply...", text: $replyText)
                    .padding(Theme.spacing12)
                    .background(Theme.cardBackground)
                    .cornerRadius(Theme.cornerRadiusSmall)
                
                Button(action: {
                    let reply = Reply(
                        authorName: replyAuthorName.isEmpty ? "Anonymous" : replyAuthorName,
                        content: replyText
                    )
                    onAddReply(reply)
                    replyText = ""
                }) {
                    Image(systemName: "arrow.up.circle.fill")
                        .font(.title2)
                        .foregroundColor(replyText.isEmpty ? Theme.textSecondary : Theme.primaryGreen)
                }
                .disabled(replyText.isEmpty)
            }
            .padding(.horizontal, Theme.spacing16)
            .padding(.bottom, Theme.spacing8)
        }
        .background(Theme.backgroundColor)
    }
}

struct ReplyCard: View {
    let reply: Reply
    
    var body: some View {
        HStack(alignment: .top, spacing: Theme.spacing12) {
            Image(systemName: "person.circle")
                .font(.title3)
                .foregroundColor(Theme.secondaryBlue)
            
            VStack(alignment: .leading, spacing: 4) {
                Text(reply.authorName)
                    .font(Theme.subheadline())
                    .foregroundColor(Theme.textPrimary)
                
                Text(reply.content)
                    .font(Theme.body())
                    .foregroundColor(Theme.textPrimary)
                    .fixedSize(horizontal: false, vertical: true)
                
                Text(reply.date, style: .relative)
                    .font(Theme.caption())
                    .foregroundColor(Theme.textSecondary)
            }
            
            Spacer()
        }
        .padding(Theme.spacing12)
        .background(Theme.cardBackground.opacity(0.5))
        .cornerRadius(Theme.cornerRadiusSmall)
    }
}
