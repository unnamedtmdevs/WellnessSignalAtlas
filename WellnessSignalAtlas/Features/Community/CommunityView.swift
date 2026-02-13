//
//  CommunityView.swift
//  WellnessSignalAtlas
//
//  Created by Simon Bakhanets on 14.02.2026.
//

import SwiftUI

struct CommunityView: View {
    @StateObject private var viewModel = CommunityViewModel()
    @State private var showingAddPost = false
    @State private var selectedPost: CommunityPost?
    
    var body: some View {
        NavigationView {
            ZStack {
                Theme.backgroundColor.ignoresSafeArea()
                
                VStack(spacing: 0) {
                    // Category Filter
                    categoryFilterSection
                    
                    // Posts List
                    ScrollView {
                        VStack(spacing: Theme.spacing12) {
                            if viewModel.filteredPosts().isEmpty {
                                emptyStateView
                            } else {
                                ForEach(viewModel.filteredPosts()) { post in
                                    CommunityPostCard(post: post) {
                                        selectedPost = post
                                    } onLike: {
                                        viewModel.likePost(post)
                                    }
                                    .padding(.horizontal, Theme.spacing16)
                                }
                            }
                        }
                        .padding(.vertical, Theme.spacing16)
                    }
                }
            }
            .navigationTitle("Community")
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button(action: {
                        showingAddPost = true
                    }) {
                        Image(systemName: "plus.circle.fill")
                            .foregroundColor(Theme.primaryGreen)
                            .font(.title2)
                    }
                }
            }
            .sheet(isPresented: $showingAddPost) {
                AddCommunityPostView { post in
                    viewModel.addPost(post)
                }
            }
            .sheet(item: $selectedPost) { post in
                PostDetailView(post: post) { reply in
                    viewModel.addReply(to: post, reply: reply)
                }
            }
        }
    }
    
    private var categoryFilterSection: some View {
        ScrollView(.horizontal, showsIndicators: false) {
            HStack(spacing: Theme.spacing8) {
                CategoryFilterButton(
                    title: "All",
                    isSelected: viewModel.selectedCategory == nil
                ) {
                    viewModel.selectedCategory = nil
                }
                
                ForEach(PostCategory.allCases, id: \.self) { category in
                    CategoryFilterButton(
                        title: category.rawValue,
                        isSelected: viewModel.selectedCategory == category
                    ) {
                        viewModel.selectedCategory = category
                    }
                }
            }
            .padding(.horizontal, Theme.spacing16)
            .padding(.vertical, Theme.spacing12)
        }
        .background(Theme.cardBackground)
    }
    
    private var emptyStateView: some View {
        VStack(spacing: Theme.spacing16) {
            Image(systemName: "bubble.left.and.bubble.right")
                .font(.system(size: 60))
                .foregroundColor(Theme.primaryGreen.opacity(0.5))
            
            Text("No Posts Yet")
                .font(Theme.title3())
                .foregroundColor(Theme.textPrimary)
            
            Text("Be the first to share your experience with the community")
                .font(Theme.body())
                .foregroundColor(Theme.textSecondary)
                .multilineTextAlignment(.center)
                .padding(.horizontal, Theme.spacing32)
            
            Button(action: {
                showingAddPost = true
            }) {
                Text("Create Post")
                    .font(Theme.headline())
                    .foregroundColor(.white)
                    .padding(.horizontal, Theme.spacing24)
                    .padding(.vertical, Theme.spacing12)
                    .background(Theme.primaryGreen)
                    .cornerRadius(Theme.cornerRadiusMedium)
            }
        }
        .frame(maxWidth: .infinity)
        .padding(.vertical, Theme.spacing32)
    }
}

struct CategoryFilterButton: View {
    let title: String
    let isSelected: Bool
    let action: () -> Void
    
    var body: some View {
        Button(action: action) {
            Text(title)
                .font(Theme.subheadline())
                .foregroundColor(isSelected ? .white : Theme.textPrimary)
                .padding(.horizontal, Theme.spacing16)
                .padding(.vertical, Theme.spacing8)
                .background(isSelected ? Theme.primaryGreen : Theme.backgroundColor)
                .cornerRadius(Theme.cornerRadiusSmall)
        }
    }
}

struct CommunityPostCard: View {
    let post: CommunityPost
    let onTap: () -> Void
    let onLike: () -> Void
    
    var body: some View {
        VStack(alignment: .leading, spacing: Theme.spacing12) {
            // Header
            HStack {
                Image(systemName: "person.circle.fill")
                    .font(.title2)
                    .foregroundColor(Theme.primaryGreen)
                
                VStack(alignment: .leading, spacing: 2) {
                    Text(post.authorName)
                        .font(Theme.headline())
                        .foregroundColor(Theme.textPrimary)
                    
                    Text(post.date, style: .relative)
                        .font(Theme.caption())
                        .foregroundColor(Theme.textSecondary)
                }
                
                Spacer()
                
                HStack(spacing: 4) {
                    Image(systemName: post.category.icon)
                        .font(.caption)
                    Text(post.category.rawValue)
                        .font(Theme.caption())
                }
                .foregroundColor(Theme.secondaryBlue)
                .padding(.horizontal, Theme.spacing8)
                .padding(.vertical, 4)
                .background(Theme.secondaryBlue.opacity(0.1))
                .cornerRadius(Theme.cornerRadiusSmall)
            }
            
            // Content
            Text(post.content)
                .font(Theme.body())
                .foregroundColor(Theme.textPrimary)
                .fixedSize(horizontal: false, vertical: true)
            
            // Actions
            HStack(spacing: Theme.spacing24) {
                Button(action: onLike) {
                    HStack(spacing: 4) {
                        Image(systemName: "heart.fill")
                        Text("\(post.likes)")
                    }
                    .font(Theme.subheadline())
                    .foregroundColor(Theme.errorRed)
                }
                
                Button(action: onTap) {
                    HStack(spacing: 4) {
                        Image(systemName: "bubble.right")
                        Text("\(post.replies.count)")
                    }
                    .font(Theme.subheadline())
                    .foregroundColor(Theme.secondaryBlue)
                }
                
                Spacer()
            }
        }
        .padding(Theme.spacing16)
        .background(Theme.cardBackground)
        .cornerRadius(Theme.cornerRadiusMedium)
        .onTapGesture {
            onTap()
        }
    }
}
