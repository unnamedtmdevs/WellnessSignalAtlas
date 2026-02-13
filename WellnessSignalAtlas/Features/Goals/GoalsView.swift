//
//  GoalsView.swift
//  WellnessSignalAtlas
//
//  Created by Simon Bakhanets on 14.02.2026.
//

import SwiftUI

struct GoalsView: View {
    @StateObject private var viewModel = GoalsViewModel()
    @State private var selectedGoal: HealthGoal?
    @State private var showingBadges = false
    
    var body: some View {
        NavigationView {
            ZStack {
                Theme.backgroundColor.ignoresSafeArea()
                
                ScrollView {
                    VStack(spacing: Theme.spacing16) {
                        // Badges Preview
                        badgesPreviewSection
                        
                        // Active Goals
                        if !viewModel.getActiveGoals().isEmpty {
                            activeGoalsSection
                        }
                        
                        // Completed Goals
                        if !viewModel.getCompletedGoals().isEmpty {
                            completedGoalsSection
                        }
                        
                        // Empty State
                        if viewModel.goals.isEmpty {
                            emptyStateView
                        }
                    }
                    .padding(.vertical, Theme.spacing16)
                }
            }
            .navigationTitle("Health Goals")
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button(action: {
                        selectedGoal = HealthGoal(
                            title: "",
                            description: "",
                            targetValue: 10,
                            targetDate: Calendar.current.date(byAdding: .day, value: 30, to: Date()) ?? Date()
                        )
                    }) {
                        Image(systemName: "plus.circle.fill")
                            .foregroundColor(Theme.primaryGreen)
                            .font(.title2)
                    }
                }
            }
            .sheet(item: $selectedGoal) { goal in
                AddGoalView(goal: goal) { newGoal in
                    if goal.title.isEmpty {
                        viewModel.addGoal(newGoal)
                    } else {
                        viewModel.updateGoal(newGoal)
                    }
                }
            }
            .sheet(isPresented: $showingBadges) {
                BadgesView(badges: viewModel.badges)
            }
        }
    }
    
    private var badgesPreviewSection: some View {
        VStack(alignment: .leading, spacing: Theme.spacing12) {
            HStack {
                Text("Achievements")
                    .font(Theme.headline())
                    .foregroundColor(Theme.textPrimary)
                
                Spacer()
                
                Button(action: {
                    showingBadges = true
                }) {
                    Text("View All")
                        .font(Theme.subheadline())
                        .foregroundColor(Theme.primaryGreen)
                }
            }
            .padding(.horizontal, Theme.spacing16)
            
            ScrollView(.horizontal, showsIndicators: false) {
                HStack(spacing: Theme.spacing12) {
                    ForEach(viewModel.getUnlockedBadges().prefix(5)) { badge in
                        BadgeCard(badge: badge, size: 60)
                    }
                    
                    if viewModel.getUnlockedBadges().count < viewModel.badges.count {
                        Button(action: {
                            showingBadges = true
                        }) {
                            VStack {
                                Image(systemName: "ellipsis")
                                    .font(.title)
                                    .foregroundColor(Theme.textSecondary)
                                    .frame(width: 60, height: 60)
                                    .background(Theme.cardBackground)
                                    .cornerRadius(Theme.cornerRadiusSmall)
                                
                                Text("+\(viewModel.badges.count - viewModel.getUnlockedBadges().count)")
                                    .font(Theme.caption())
                                    .foregroundColor(Theme.textSecondary)
                            }
                        }
                    }
                }
                .padding(.horizontal, Theme.spacing16)
            }
        }
    }
    
    private var activeGoalsSection: some View {
        VStack(alignment: .leading, spacing: Theme.spacing12) {
            Text("Active Goals")
                .font(Theme.headline())
                .foregroundColor(Theme.textPrimary)
                .padding(.horizontal, Theme.spacing16)
            
            ForEach(viewModel.getActiveGoals()) { goal in
                GoalCard(goal: goal) {
                    selectedGoal = goal
                } onIncrement: {
                    viewModel.incrementGoalProgress(goal)
                } onDelete: {
                    viewModel.deleteGoal(goal)
                }
                .padding(.horizontal, Theme.spacing16)
            }
        }
    }
    
    private var completedGoalsSection: some View {
        VStack(alignment: .leading, spacing: Theme.spacing12) {
            Text("Completed Goals")
                .font(Theme.headline())
                .foregroundColor(Theme.textPrimary)
                .padding(.horizontal, Theme.spacing16)
            
            ForEach(viewModel.getCompletedGoals()) { goal in
                CompletedGoalCard(goal: goal)
                    .padding(.horizontal, Theme.spacing16)
            }
        }
    }
    
    private var emptyStateView: some View {
        VStack(spacing: Theme.spacing16) {
            Image(systemName: "target")
                .font(.system(size: 60))
                .foregroundColor(Theme.primaryGreen.opacity(0.5))
            
            Text("No Goals Yet")
                .font(Theme.title3())
                .foregroundColor(Theme.textPrimary)
            
            Text("Set health goals and track your progress toward better wellness")
                .font(Theme.body())
                .foregroundColor(Theme.textSecondary)
                .multilineTextAlignment(.center)
                .padding(.horizontal, Theme.spacing32)
            
            Button(action: {
                selectedGoal = HealthGoal(
                    title: "",
                    description: "",
                    targetValue: 10,
                    targetDate: Calendar.current.date(byAdding: .day, value: 30, to: Date()) ?? Date()
                )
            }) {
                Text("Create First Goal")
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

struct GoalCard: View {
    let goal: HealthGoal
    let onTap: () -> Void
    let onIncrement: () -> Void
    let onDelete: () -> Void
    
    var body: some View {
        VStack(alignment: .leading, spacing: Theme.spacing12) {
            HStack {
                Image(systemName: goal.category.icon)
                    .foregroundColor(Theme.primaryGreen)
                
                Text(goal.title)
                    .font(Theme.headline())
                    .foregroundColor(Theme.textPrimary)
                
                Spacer()
            }
            
            Text(goal.description)
                .font(Theme.body())
                .foregroundColor(Theme.textSecondary)
                .fixedSize(horizontal: false, vertical: true)
            
            // Progress Bar
            VStack(alignment: .leading, spacing: 4) {
                HStack {
                    Text("Progress")
                        .font(Theme.caption())
                        .foregroundColor(Theme.textSecondary)
                    
                    Spacer()
                    
                    Text("\(goal.currentValue) / \(goal.targetValue)")
                        .font(Theme.caption())
                        .foregroundColor(Theme.textPrimary)
                }
                
                GeometryReader { geometry in
                    ZStack(alignment: .leading) {
                        RoundedRectangle(cornerRadius: 4)
                            .fill(Theme.textSecondary.opacity(0.2))
                        
                        RoundedRectangle(cornerRadius: 4)
                            .fill(Theme.primaryGreen)
                            .frame(width: geometry.size.width * CGFloat(goal.progress))
                    }
                }
                .frame(height: 8)
            }
            
            HStack {
                HStack(spacing: 4) {
                    Image(systemName: "calendar")
                        .font(.caption)
                    Text(goal.targetDate, style: .date)
                        .font(Theme.caption())
                }
                .foregroundColor(Theme.textSecondary)
                
                Spacer()
                
                Button(action: onIncrement) {
                    HStack(spacing: 4) {
                        Image(systemName: "plus.circle.fill")
                        Text("Update")
                    }
                    .font(Theme.subheadline())
                    .foregroundColor(Theme.primaryGreen)
                }
            }
        }
        .padding(Theme.spacing16)
        .background(Theme.cardBackground)
        .cornerRadius(Theme.cornerRadiusMedium)
        .onTapGesture {
            onTap()
        }
        .contextMenu {
            Button(role: .destructive) {
                onDelete()
            } label: {
                Label("Delete", systemImage: "trash")
            }
        }
    }
}

struct CompletedGoalCard: View {
    let goal: HealthGoal
    
    var body: some View {
        HStack(spacing: Theme.spacing12) {
            Image(systemName: "checkmark.circle.fill")
                .font(.title2)
                .foregroundColor(Theme.successGreen)
            
            VStack(alignment: .leading, spacing: 4) {
                Text(goal.title)
                    .font(Theme.headline())
                    .foregroundColor(Theme.textPrimary)
                
                Text("Completed!")
                    .font(Theme.caption())
                    .foregroundColor(Theme.successGreen)
            }
            
            Spacer()
        }
        .padding(Theme.spacing16)
        .background(Theme.cardBackground)
        .cornerRadius(Theme.cornerRadiusMedium)
    }
}

struct BadgeCard: View {
    let badge: Badge
    let size: CGFloat
    
    var body: some View {
        VStack(spacing: 4) {
            Image(systemName: badge.icon)
                .font(.system(size: size * 0.5))
                .foregroundColor(badge.isUnlocked ? Theme.primaryGreen : Theme.textSecondary)
                .frame(width: size, height: size)
                .background(badge.isUnlocked ? Theme.primaryGreen.opacity(0.1) : Theme.cardBackground)
                .cornerRadius(Theme.cornerRadiusSmall)
            
            Text(badge.title)
                .font(Theme.caption())
                .foregroundColor(Theme.textPrimary)
                .lineLimit(1)
                .minimumScaleFactor(0.7)
                .frame(width: size)
        }
    }
}
