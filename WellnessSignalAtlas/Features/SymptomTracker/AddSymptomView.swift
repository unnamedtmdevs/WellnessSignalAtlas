//
//  AddSymptomView.swift
//  WellnessSignalAtlas
//
//  Created by Simon Bakhanets on 14.02.2026.
//

import SwiftUI

struct AddSymptomView: View {
    @Environment(\.presentationMode) var presentationMode
    @State private var symptom: Symptom
    let onSave: (Symptom) -> Void
    
    init(symptom: Symptom, onSave: @escaping (Symptom) -> Void) {
        _symptom = State(initialValue: symptom)
        self.onSave = onSave
    }
    
    var body: some View {
        NavigationView {
            ZStack {
                Theme.backgroundColor.ignoresSafeArea()
                
                ScrollView {
                    VStack(spacing: Theme.spacing24) {
                        // Name Field
                        VStack(alignment: .leading, spacing: Theme.spacing8) {
                            Text("Symptom Name")
                                .font(Theme.headline())
                                .foregroundColor(Theme.textPrimary)
                            
                            TextField("e.g., Headache", text: $symptom.name)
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
                                ForEach(SymptomCategory.allCases, id: \.self) { category in
                                    CategoryButton(
                                        category: category,
                                        isSelected: symptom.category == category
                                    ) {
                                        symptom.category = category
                                    }
                                }
                            }
                        }
                        
                        // Severity Slider
                        VStack(alignment: .leading, spacing: Theme.spacing8) {
                            HStack {
                                Text("Severity")
                                    .font(Theme.headline())
                                    .foregroundColor(Theme.textPrimary)
                                
                                Spacer()
                                
                                Text("\(symptom.severity)")
                                    .font(Theme.title2())
                                    .foregroundColor(severityColor(symptom.severity))
                            }
                            
                            Slider(value: Binding(
                                get: { Double(symptom.severity) },
                                set: { symptom.severity = Int($0) }
                            ), in: 1...10, step: 1)
                                .accentColor(severityColor(symptom.severity))
                            
                            HStack {
                                Text("Mild")
                                    .font(Theme.caption())
                                    .foregroundColor(Theme.textSecondary)
                                Spacer()
                                Text("Severe")
                                    .font(Theme.caption())
                                    .foregroundColor(Theme.textSecondary)
                            }
                        }
                        
                        // Date Picker
                        VStack(alignment: .leading, spacing: Theme.spacing8) {
                            Text("Date")
                                .font(Theme.headline())
                                .foregroundColor(Theme.textPrimary)
                            
                            DatePicker("", selection: $symptom.date, displayedComponents: [.date, .hourAndMinute])
                                .datePickerStyle(.compact)
                                .labelsHidden()
                        }
                        
                        // Notes Field
                        VStack(alignment: .leading, spacing: Theme.spacing8) {
                            Text("Notes (Optional)")
                                .font(Theme.headline())
                                .foregroundColor(Theme.textPrimary)
                            
                            TextEditor(text: $symptom.notes)
                                .frame(height: 100)
                                .padding(Theme.spacing8)
                                .background(Theme.cardBackground)
                                .cornerRadius(Theme.cornerRadiusSmall)
                        }
                        
                        // Save Button
                        Button(action: {
                            onSave(symptom)
                            presentationMode.wrappedValue.dismiss()
                        }) {
                            Text("Save Symptom")
                                .font(Theme.headline())
                                .foregroundColor(.white)
                                .frame(maxWidth: .infinity)
                                .padding(Theme.spacing16)
                                .background(symptom.name.isEmpty ? Theme.textSecondary : Theme.primaryGreen)
                                .cornerRadius(Theme.cornerRadiusMedium)
                        }
                        .disabled(symptom.name.isEmpty)
                    }
                    .padding(Theme.spacing16)
                }
            }
            .navigationTitle(symptom.name.isEmpty ? "Add Symptom" : "Edit Symptom")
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
    
    private func severityColor(_ severity: Int) -> Color {
        switch severity {
        case 1...3:
            return Theme.successGreen
        case 4...6:
            return Theme.warningOrange
        default:
            return Theme.errorRed
        }
    }
}

struct CategoryButton: View {
    let category: SymptomCategory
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
