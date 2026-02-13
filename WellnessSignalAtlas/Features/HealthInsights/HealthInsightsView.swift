//
//  HealthInsightsView.swift
//  WellnessSignalAtlas
//
//  Created by Simon Bakhanets on 14.02.2026.
//

import SwiftUI

struct HealthInsightsView: View {
    @StateObject private var viewModel = HealthInsightsViewModel()
    
    var body: some View {
        NavigationView {
            ZStack {
                Theme.backgroundColor.ignoresSafeArea()
                
                ScrollView {
                    VStack(spacing: Theme.spacing16) {
                        // Header
                        headerSection
                        
                        // Insights Section
                        insightsSection
                        
                        // Recommendations Section
                        recommendationsSection
                    }
                    .padding(.vertical, Theme.spacing16)
                }
            }
            .navigationTitle("Health Insights")
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button(action: {
                        viewModel.refresh()
                    }) {
                        Image(systemName: "arrow.clockwise")
                            .foregroundColor(Theme.primaryGreen)
                    }
                }
            }
        }
        .onAppear {
            viewModel.loadInsights()
        }
    }
    
    private var headerSection: some View {
        VStack(spacing: Theme.spacing8) {
            Image(systemName: "sparkles")
                .font(.system(size: 40))
                .foregroundColor(Theme.primaryGreen)
            
            Text("Your Health Insights")
                .font(Theme.title3())
                .foregroundColor(Theme.textPrimary)
            
            Text("Based on your symptom tracking")
                .font(Theme.subheadline())
                .foregroundColor(Theme.textSecondary)
        }
        .frame(maxWidth: .infinity)
        .padding(Theme.spacing16)
        .background(Theme.cardBackground)
        .cornerRadius(Theme.cornerRadiusMedium)
        .padding(.horizontal, Theme.spacing16)
    }
    
    private var insightsSection: some View {
        VStack(alignment: .leading, spacing: Theme.spacing12) {
            Text("Insights")
                .font(Theme.headline())
                .foregroundColor(Theme.textPrimary)
                .padding(.horizontal, Theme.spacing16)
            
            if viewModel.insights.isEmpty {
                emptyInsightsView
            } else {
                ForEach(viewModel.insights) { insight in
                    InsightCard(insight: insight)
                        .padding(.horizontal, Theme.spacing16)
                }
            }
        }
    }
    
    private var recommendationsSection: some View {
        VStack(alignment: .leading, spacing: Theme.spacing12) {
            Text("Recommendations")
                .font(Theme.headline())
                .foregroundColor(Theme.textPrimary)
                .padding(.horizontal, Theme.spacing16)
            
            if viewModel.recommendations.isEmpty {
                emptyRecommendationsView
            } else {
                ForEach(viewModel.recommendations, id: \.self) { recommendation in
                    RecommendationCard(recommendation: recommendation)
                        .padding(.horizontal, Theme.spacing16)
                }
            }
        }
    }
    
    private var emptyInsightsView: some View {
        VStack(spacing: Theme.spacing12) {
            Image(systemName: "chart.line.uptrend.xyaxis")
                .font(.system(size: 40))
                .foregroundColor(Theme.textSecondary)
            
            Text("No insights yet")
                .font(Theme.body())
                .foregroundColor(Theme.textSecondary)
            
            Text("Track more symptoms to get personalized insights")
                .font(Theme.caption())
                .foregroundColor(Theme.textSecondary)
                .multilineTextAlignment(.center)
        }
        .frame(maxWidth: .infinity)
        .padding(Theme.spacing24)
        .background(Theme.cardBackground)
        .cornerRadius(Theme.cornerRadiusMedium)
        .padding(.horizontal, Theme.spacing16)
    }
    
    private var emptyRecommendationsView: some View {
        VStack(spacing: Theme.spacing12) {
            Image(systemName: "lightbulb")
                .font(.system(size: 40))
                .foregroundColor(Theme.textSecondary)
            
            Text("No recommendations yet")
                .font(Theme.body())
                .foregroundColor(Theme.textSecondary)
        }
        .frame(maxWidth: .infinity)
        .padding(Theme.spacing24)
        .background(Theme.cardBackground)
        .cornerRadius(Theme.cornerRadiusMedium)
        .padding(.horizontal, Theme.spacing16)
    }
}

struct InsightCard: View {
    let insight: HealthInsight
    
    var body: some View {
        HStack(alignment: .top, spacing: Theme.spacing12) {
            Image(systemName: insight.type.icon)
                .font(.title2)
                .foregroundColor(colorForType(insight.type))
                .frame(width: 40, height: 40)
                .background(colorForType(insight.type).opacity(0.1))
                .cornerRadius(Theme.cornerRadiusSmall)
            
            VStack(alignment: .leading, spacing: Theme.spacing8) {
                Text(insight.title)
                    .font(Theme.headline())
                    .foregroundColor(Theme.textPrimary)
                
                Text(insight.description)
                    .font(Theme.body())
                    .foregroundColor(Theme.textSecondary)
                    .fixedSize(horizontal: false, vertical: true)
                
                Text(insight.date, style: .relative)
                    .font(Theme.caption())
                    .foregroundColor(Theme.textSecondary)
            }
            
            Spacer()
        }
        .padding(Theme.spacing16)
        .background(Theme.cardBackground)
        .cornerRadius(Theme.cornerRadiusMedium)
    }
    
    private func colorForType(_ type: InsightType) -> Color {
        switch type {
        case .success:
            return Theme.successGreen
        case .warning:
            return Theme.warningOrange
        case .info:
            return Theme.secondaryBlue
        }
    }
}

struct RecommendationCard: View {
    let recommendation: String
    
    var body: some View {
        HStack(spacing: Theme.spacing12) {
            Image(systemName: "checkmark.circle.fill")
                .font(.title3)
                .foregroundColor(Theme.primaryGreen)
            
            Text(recommendation)
                .font(Theme.body())
                .foregroundColor(Theme.textPrimary)
                .fixedSize(horizontal: false, vertical: true)
            
            Spacer()
        }
        .padding(Theme.spacing16)
        .background(Theme.cardBackground)
        .cornerRadius(Theme.cornerRadiusMedium)
    }
}
