//
//  BadgesView.swift
//  WellnessSignalAtlas
//
//  Created by Simon Bakhanets on 14.02.2026.
//

import SwiftUI

struct BadgesView: View {
    @Environment(\.presentationMode) var presentationMode
    let badges: [Badge]
    
    var body: some View {
        NavigationView {
            ZStack {
                Theme.backgroundColor.ignoresSafeArea()
                
                ScrollView {
                    VStack(spacing: Theme.spacing16) {
                        // Header
                        VStack(spacing: Theme.spacing8) {
                            Image(systemName: "star.circle.fill")
                                .font(.system(size: 60))
                                .foregroundColor(Theme.primaryGreen)
                            
                            Text("Your Achievements")
                                .font(Theme.title2())
                                .foregroundColor(Theme.textPrimary)
                            
                            Text("\(badges.filter { $0.isUnlocked }.count) of \(badges.count) unlocked")
                                .font(Theme.subheadline())
                                .foregroundColor(Theme.textSecondary)
                        }
                        .padding(Theme.spacing16)
                        
                        // Badges Grid
                        LazyVGrid(columns: [GridItem(.flexible()), GridItem(.flexible())], spacing: Theme.spacing16) {
                            ForEach(badges) { badge in
                                BadgeDetailCard(badge: badge)
                            }
                        }
                        .padding(.horizontal, Theme.spacing16)
                    }
                    .padding(.vertical, Theme.spacing16)
                }
            }
            .navigationTitle("Achievements")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button("Done") {
                        presentationMode.wrappedValue.dismiss()
                    }
                }
            }
        }
    }
}

struct BadgeDetailCard: View {
    let badge: Badge
    
    var body: some View {
        VStack(spacing: Theme.spacing12) {
            Image(systemName: badge.icon)
                .font(.system(size: 50))
                .foregroundColor(badge.isUnlocked ? Theme.primaryGreen : Theme.textSecondary)
                .frame(width: 80, height: 80)
                .background(badge.isUnlocked ? Theme.primaryGreen.opacity(0.1) : Theme.cardBackground)
                .cornerRadius(Theme.cornerRadiusMedium)
            
            Text(badge.title)
                .font(Theme.headline())
                .foregroundColor(Theme.textPrimary)
                .multilineTextAlignment(.center)
            
            Text(badge.description)
                .font(Theme.caption())
                .foregroundColor(Theme.textSecondary)
                .multilineTextAlignment(.center)
                .fixedSize(horizontal: false, vertical: true)
            
            if badge.isUnlocked {
                if let date = badge.unlockedDate {
                    Text(date, style: .date)
                        .font(Theme.caption())
                        .foregroundColor(Theme.successGreen)
                }
            } else {
                Text(badge.requirement)
                    .font(Theme.caption())
                    .foregroundColor(Theme.textSecondary)
                    .padding(.horizontal, Theme.spacing8)
                    .padding(.vertical, 4)
                    .background(Theme.textSecondary.opacity(0.1))
                    .cornerRadius(Theme.cornerRadiusSmall)
            }
        }
        .padding(Theme.spacing16)
        .background(Theme.cardBackground)
        .cornerRadius(Theme.cornerRadiusMedium)
        .opacity(badge.isUnlocked ? 1.0 : 0.6)
    }
}
