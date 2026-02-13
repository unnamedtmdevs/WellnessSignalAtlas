//
//  SymptomChartView.swift
//  WellnessSignalAtlas
//
//  Created by Simon Bakhanets on 14.02.2026.
//

import SwiftUI

struct SymptomChartView: View {
    let symptoms: [Symptom]
    
    private var dailyData: [(date: Date, avgSeverity: Double)] {
        let calendar = Calendar.current
        let grouped = Dictionary(grouping: symptoms) { symptom in
            calendar.startOfDay(for: symptom.date)
        }
        
        return grouped.map { date, symptoms in
            let avg = Double(symptoms.reduce(0) { $0 + $1.severity }) / Double(symptoms.count)
            return (date: date, avgSeverity: avg)
        }.sorted { $0.date < $1.date }
    }
    
    var body: some View {
        VStack(alignment: .leading, spacing: Theme.spacing12) {
            Text("Symptom Severity Trend")
                .font(Theme.headline())
                .foregroundColor(Theme.textPrimary)
            
            if dailyData.isEmpty {
                Text("No data to display")
                    .font(Theme.body())
                    .foregroundColor(Theme.textSecondary)
                    .frame(maxWidth: .infinity, alignment: .center)
                    .padding(.vertical, Theme.spacing24)
            } else {
                GeometryReader { geometry in
                    ZStack(alignment: .bottomLeading) {
                        // Grid lines
                        VStack(spacing: 0) {
                            ForEach(0..<5) { i in
                                Divider()
                                    .background(Theme.textSecondary.opacity(0.2))
                                if i < 4 {
                                    Spacer()
                                }
                            }
                        }
                        
                        // Chart bars
                        HStack(alignment: .bottom, spacing: 4) {
                            ForEach(dailyData.prefix(14), id: \.date) { data in
                                VStack {
                                    Spacer()
                                    RoundedRectangle(cornerRadius: 4)
                                        .fill(colorForSeverity(data.avgSeverity))
                                        .frame(height: CGFloat(data.avgSeverity / 10.0) * (geometry.size.height - 20))
                                }
                            }
                        }
                        .padding(.top, 10)
                    }
                }
                .frame(height: 200)
            }
        }
        .padding(Theme.spacing16)
        .background(Theme.cardBackground)
        .cornerRadius(Theme.cornerRadiusMedium)
    }
    
    private func colorForSeverity(_ severity: Double) -> Color {
        switch severity {
        case 0..<4:
            return Theme.successGreen
        case 4..<7:
            return Theme.warningOrange
        default:
            return Theme.errorRed
        }
    }
}
