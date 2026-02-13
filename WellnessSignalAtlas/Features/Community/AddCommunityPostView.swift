//
//  AddCommunityPostView.swift
//  WellnessSignalAtlas
//
//  Created by Simon Bakhanets on 14.02.2026.
//

import SwiftUI

struct AddCommunityPostView: View {
    @Environment(\.presentationMode) var presentationMode
    @State private var content = ""
    @State private var selectedCategory: PostCategory = .general
    @State private var authorName = "Anonymous"
    
    let onSave: (CommunityPost) -> Void
    
    var body: some View {
        NavigationView {
            ZStack {
                Theme.backgroundColor.ignoresSafeArea()
                
                ScrollView {
                    VStack(spacing: Theme.spacing24) {
                        // Author Name
                        VStack(alignment: .leading, spacing: Theme.spacing8) {
                            Text("Your Name (Optional)")
                                .font(Theme.headline())
                                .foregroundColor(Theme.textPrimary)
                            
                            TextField("Anonymous", text: $authorName)
                                .padding(Theme.spacing12)
                                .background(Theme.cardBackground)
                                .cornerRadius(Theme.cornerRadiusSmall)
                        }
                        
                        // Category Selection
                        VStack(alignment: .leading, spacing: Theme.spacing8) {
                            Text("Category")
                                .font(Theme.headline())
                                .foregroundColor(Theme.textPrimary)
                            
                            LazyVGrid(columns: [GridItem(.flexible()), GridItem(.flexible())], spacing: Theme.spacing12) {
                                ForEach(PostCategory.allCases, id: \.self) { category in
                                    PostCategoryButton(
                                        category: category,
                                        isSelected: selectedCategory == category
                                    ) {
                                        selectedCategory = category
                                    }
                                }
                            }
                        }
                        
                        // Content
                        VStack(alignment: .leading, spacing: Theme.spacing8) {
                            Text("Your Message")
                                .font(Theme.headline())
                                .foregroundColor(Theme.textPrimary)
                            
                            TextEditor(text: $content)
                                .frame(height: 150)
                                .padding(Theme.spacing8)
                                .background(Theme.cardBackground)
                                .cornerRadius(Theme.cornerRadiusSmall)
                        }
                        
                        // Save Button
                        Button(action: {
                            let post = CommunityPost(
                                authorName: authorName.isEmpty ? "Anonymous" : authorName,
                                content: content,
                                category: selectedCategory
                            )
                            onSave(post)
                            presentationMode.wrappedValue.dismiss()
                        }) {
                            Text("Post to Community")
                                .font(Theme.headline())
                                .foregroundColor(.white)
                                .frame(maxWidth: .infinity)
                                .padding(Theme.spacing16)
                                .background(content.isEmpty ? Theme.textSecondary : Theme.primaryGreen)
                                .cornerRadius(Theme.cornerRadiusMedium)
                        }
                        .disabled(content.isEmpty)
                    }
                    .padding(Theme.spacing16)
                }
            }
            .navigationTitle("New Post")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .navigationBarLeading) {
                    Button("Cancel") {
                        presentationMode.wrappedValue.dismiss()
                    }
                }
            }
        }
    }
}

struct PostCategoryButton: View {
    let category: PostCategory
    let isSelected: Bool
    let action: () -> Void
    
    var body: some View {
        Button(action: action) {
            HStack {
                Image(systemName: category.icon)
                    .font(.body)
                
                Text(category.rawValue)
                    .font(Theme.subheadline())
                    .lineLimit(1)
                    .minimumScaleFactor(0.7)
            }
            .foregroundColor(isSelected ? .white : Theme.textPrimary)
            .padding(.vertical, Theme.spacing12)
            .frame(maxWidth: .infinity)
            .background(isSelected ? Theme.primaryGreen : Theme.cardBackground)
            .cornerRadius(Theme.cornerRadiusSmall)
        }
    }
}
