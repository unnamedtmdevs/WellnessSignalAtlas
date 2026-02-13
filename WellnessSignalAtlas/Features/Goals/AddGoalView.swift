//
//  AddGoalView.swift
//  WellnessSignalAtlas
//
//  Created by Simon Bakhanets on 14.02.2026.
//

import SwiftUI

struct AddGoalView: View {
    @Environment(\.presentationMode) var presentationMode
    @State private var goal: HealthGoal
    let onSave: (HealthGoal) -> Void
    
    init(goal: HealthGoal, onSave: @escaping (HealthGoal) -> Void) {
        _goal = State(initialValue: goal)
        self.onSave = onSave
    }
    
    var body: some View {
        NavigationView {
            ZStack {
                Theme.backgroundColor.ignoresSafeArea()
                
                ScrollView {
                    VStack(spacing: Theme.spacing24) {
                        // Title
                        VStack(alignment: .leading, spacing: Theme.spacing8) {
                            Text("Goal Title")
                                .font(Theme.headline())
                                .foregroundColor(Theme.textPrimary)
                            
                            TextField("e.g., Drink 8 glasses of water daily", text: $goal.title)
                                .padding(Theme.spacing12)
                                .background(Theme.cardBackground)
                                .cornerRadius(Theme.cornerRadiusSmall)
                        }
                        
                        // Description
                        VStack(alignment: .leading, spacing: Theme.spacing8) {
                            Text("Description")
                                .font(Theme.headline())
                                .foregroundColor(Theme.textPrimary)
                            
                            TextEditor(text: $goal.description)
                                .frame(height: 80)
                                .padding(Theme.spacing8)
                                .background(Theme.cardBackground)
                                .cornerRadius(Theme.cornerRadiusSmall)
                        }
                        
                        // Category
                        VStack(alignment: .leading, spacing: Theme.spacing8) {
                            Text("Category")
                                .font(Theme.headline())
                                .foregroundColor(Theme.textPrimary)
                            
                            LazyVGrid(columns: [GridItem(.flexible()), GridItem(.flexible())], spacing: Theme.spacing12) {
                                ForEach(GoalCategory.allCases, id: \.self) { category in
                                    GoalCategoryButton(
                                        category: category,
                                        isSelected: goal.category == category
                                    ) {
                                        goal.category = category
                                    }
                                }
                            }
                        }
                        
                        // Target Value
                        VStack(alignment: .leading, spacing: Theme.spacing8) {
                            Text("Target")
                                .font(Theme.headline())
                                .foregroundColor(Theme.textPrimary)
                            
                            HStack {
                                Stepper(value: $goal.targetValue, in: 1...1000) {
                                    Text("\(goal.targetValue)")
                                        .font(Theme.title2())
                                        .foregroundColor(Theme.textPrimary)
                                }
                            }
                            .padding(Theme.spacing12)
                            .background(Theme.cardBackground)
                            .cornerRadius(Theme.cornerRadiusSmall)
                        }
                        
                        // Target Date
                        VStack(alignment: .leading, spacing: Theme.spacing8) {
                            Text("Target Date")
                                .font(Theme.headline())
                                .foregroundColor(Theme.textPrimary)
                            
                            DatePicker("", selection: $goal.targetDate, in: Date()..., displayedComponents: .date)
                                .datePickerStyle(.compact)
                                .labelsHidden()
                        }
                        
                        // Save Button
                        Button(action: {
                            onSave(goal)
                            presentationMode.wrappedValue.dismiss()
                        }) {
                            Text("Save Goal")
                                .font(Theme.headline())
                                .foregroundColor(.white)
                                .frame(maxWidth: .infinity)
                                .padding(Theme.spacing16)
                                .background(goal.title.isEmpty ? Theme.textSecondary : Theme.primaryGreen)
                                .cornerRadius(Theme.cornerRadiusMedium)
                        }
                        .disabled(goal.title.isEmpty)
                    }
                    .padding(Theme.spacing16)
                }
            }
            .navigationTitle(goal.title.isEmpty ? "New Goal" : "Edit Goal")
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

struct GoalCategoryButton: View {
    let category: GoalCategory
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
                    .minimumScaleFactor(0.8)
            }
            .foregroundColor(isSelected ? .white : Theme.textPrimary)
            .padding(.vertical, Theme.spacing12)
            .frame(maxWidth: .infinity)
            .background(isSelected ? Theme.primaryGreen : Theme.cardBackground)
            .cornerRadius(Theme.cornerRadiusSmall)
        }
    }
}
