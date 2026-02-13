//
//  SymptomTrackerView.swift
//  WellnessSignalAtlas
//
//  Created by Simon Bakhanets on 14.02.2026.
//

import SwiftUI

struct SymptomTrackerView: View {
    @StateObject private var viewModel = SymptomTrackerViewModel()
    @State private var selectedSymptom: Symptom?
    
    var body: some View {
        NavigationView {
            ZStack {
                Theme.backgroundColor.ignoresSafeArea()
                
                ScrollView {
                    VStack(spacing: Theme.spacing16) {
                        // Chart Section
                        if !viewModel.symptoms.isEmpty {
                            SymptomChartView(symptoms: viewModel.getSymptomsForLastWeek())
                                .padding(.horizontal, Theme.spacing16)
                        }
                        
                        // Stats Section
                        if !viewModel.symptoms.isEmpty {
                            statsSection
                        }
                        
                        // Recent Symptoms Section
                        recentSymptomsSection
                    }
                    .padding(.vertical, Theme.spacing16)
                }
            }
            .navigationTitle("Symptom Tracker")
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button(action: {
                        selectedSymptom = Symptom(name: "", severity: 5, category: .other)
                    }) {
                        Image(systemName: "plus.circle.fill")
                            .foregroundColor(Theme.primaryGreen)
                            .font(.title2)
                    }
                }
            }
            .sheet(item: $selectedSymptom) { symptom in
                AddSymptomView(symptom: symptom) { newSymptom in
                    if symptom.name.isEmpty {
                        viewModel.addSymptom(newSymptom)
                    } else {
                        viewModel.updateSymptom(newSymptom)
                    }
                }
            }
        }
    }
    
    private var statsSection: some View {
        HStack(spacing: Theme.spacing12) {
            StatCard(
                title: "Total",
                value: "\(viewModel.symptoms.count)",
                icon: "list.bullet.clipboard",
                color: Theme.primaryGreen
            )
            
            StatCard(
                title: "Avg Severity",
                value: String(format: "%.1f", viewModel.getAverageSeverity()),
                icon: "chart.bar",
                color: Theme.secondaryBlue
            )
            
            StatCard(
                title: "This Week",
                value: "\(viewModel.getSymptomsForLastWeek().count)",
                icon: "calendar",
                color: Theme.warningOrange
            )
        }
        .padding(.horizontal, Theme.spacing16)
    }
    
    private var recentSymptomsSection: some View {
        VStack(alignment: .leading, spacing: Theme.spacing12) {
            Text("Recent Symptoms")
                .font(Theme.headline())
                .foregroundColor(Theme.textPrimary)
                .padding(.horizontal, Theme.spacing16)
            
            if viewModel.symptoms.isEmpty {
                emptyStateView
            } else {
                ForEach(viewModel.symptoms.sorted(by: { $0.date > $1.date }).prefix(10)) { symptom in
                    SymptomRowView(symptom: symptom) {
                        selectedSymptom = symptom
                    } onDelete: {
                        viewModel.deleteSymptom(symptom)
                    }
                    .padding(.horizontal, Theme.spacing16)
                }
            }
        }
    }
    
    private var emptyStateView: some View {
        VStack(spacing: Theme.spacing16) {
            Image(systemName: "heart.text.square")
                .font(.system(size: 60))
                .foregroundColor(Theme.primaryGreen.opacity(0.5))
            
            Text("No Symptoms Logged")
                .font(Theme.title3())
                .foregroundColor(Theme.textPrimary)
            
            Text("Start tracking your symptoms to gain insights into your health patterns")
                .font(Theme.body())
                .foregroundColor(Theme.textSecondary)
                .multilineTextAlignment(.center)
                .padding(.horizontal, Theme.spacing32)
            
            Button(action: {
                selectedSymptom = Symptom(name: "", severity: 5, category: .other)
            }) {
                Text("Log First Symptom")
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

struct StatCard: View {
    let title: String
    let value: String
    let icon: String
    let color: Color
    
    var body: some View {
        VStack(spacing: Theme.spacing8) {
            Image(systemName: icon)
                .font(.title2)
                .foregroundColor(color)
            
            Text(value)
                .font(Theme.title2())
                .foregroundColor(Theme.textPrimary)
            
            Text(title)
                .font(Theme.caption())
                .foregroundColor(Theme.textSecondary)
        }
        .frame(maxWidth: .infinity)
        .padding(Theme.spacing16)
        .background(Theme.cardBackground)
        .cornerRadius(Theme.cornerRadiusMedium)
    }
}

struct SymptomRowView: View {
    let symptom: Symptom
    let onTap: () -> Void
    let onDelete: () -> Void
    
    var body: some View {
        HStack(spacing: Theme.spacing12) {
            Image(systemName: symptom.category.icon)
                .font(.title2)
                .foregroundColor(Theme.primaryGreen)
                .frame(width: 40, height: 40)
                .background(Theme.primaryGreen.opacity(0.1))
                .cornerRadius(Theme.cornerRadiusSmall)
            
            VStack(alignment: .leading, spacing: 4) {
                Text(symptom.name)
                    .font(Theme.headline())
                    .foregroundColor(Theme.textPrimary)
                
                HStack {
                    Text(symptom.category.rawValue)
                        .font(Theme.caption())
                        .foregroundColor(Theme.textSecondary)
                    
                    Text("•")
                        .foregroundColor(Theme.textSecondary)
                    
                    Text(symptom.date, style: .date)
                        .font(Theme.caption())
                        .foregroundColor(Theme.textSecondary)
                }
            }
            
            Spacer()
            
            VStack {
                Text("\(symptom.severity)")
                    .font(Theme.title3())
                    .foregroundColor(severityColor(symptom.severity))
                
                Text("severity")
                    .font(Theme.caption())
                    .foregroundColor(Theme.textSecondary)
            }
        }
        .padding(Theme.spacing12)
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
