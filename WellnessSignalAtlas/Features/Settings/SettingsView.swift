//
//  SettingsView.swift
//  WellnessSignalAtlas
//
//  Created by Simon Bakhanets on 14.02.2026.
//

import SwiftUI

struct SettingsView: View {
    @StateObject private var viewModel = SettingsViewModel()
    @AppStorage("hasCompletedOnboarding") private var hasCompletedOnboarding = true
    
    var body: some View {
        NavigationView {
            ZStack {
                Theme.backgroundColor.ignoresSafeArea()
                
                Form {
                    // Profile Section
                    Section(header: Text("Profile")) {
                        HStack {
                            Text("Name")
                                .foregroundColor(Theme.textPrimary)
                            TextField("Your Name", text: $viewModel.settings.userName)
                                .multilineTextAlignment(.trailing)
                                .foregroundColor(Theme.textSecondary)
                        }
                    }
                    
                    // Data Section
                    Section(header: Text("Data")) {
                        let stats = viewModel.getDataStatistics()
                        
                        HStack {
                            Text("Symptoms Logged")
                                .foregroundColor(Theme.textPrimary)
                            Spacer()
                            Text("\(stats.symptoms)")
                                .foregroundColor(Theme.textSecondary)
                        }
                        
                        HStack {
                            Text("Health Goals")
                                .foregroundColor(Theme.textPrimary)
                            Spacer()
                            Text("\(stats.goals)")
                                .foregroundColor(Theme.textSecondary)
                        }
                        
                        HStack {
                            Text("Community Posts")
                                .foregroundColor(Theme.textPrimary)
                            Spacer()
                            Text("\(stats.posts)")
                                .foregroundColor(Theme.textSecondary)
                        }
                    }
                    
                    // About Section
                    Section(header: Text("About")) {
                        HStack {
                            Text("Version")
                                .foregroundColor(Theme.textPrimary)
                            Spacer()
                            Text("1.0.0")
                                .foregroundColor(Theme.textSecondary)
                        }
                        
                        Button(action: {
                            hasCompletedOnboarding = false
                        }) {
                            Text("Show Onboarding")
                                .foregroundColor(Theme.primaryGreen)
                        }
                    }
                    
                    // Danger Zone
                    Section(header: Text("Danger Zone")) {
                        Button(action: {
                            viewModel.showDeleteConfirmation = true
                        }) {
                            HStack {
                                Spacer()
                                Text("Delete All Data")
                                    .foregroundColor(Theme.errorRed)
                                    .font(Theme.headline())
                                Spacer()
                            }
                        }
                    }
                }
            }
            .navigationTitle("Settings")
            .onChange(of: viewModel.settings) { _ in
                viewModel.saveSettings()
            }
            .alert(isPresented: $viewModel.showDeleteConfirmation) {
                Alert(
                    title: Text("Delete All Data?"),
                    message: Text("This will permanently delete all your symptoms, goals, and community posts. This action cannot be undone."),
                    primaryButton: .destructive(Text("Delete")) {
                        viewModel.deleteAllData()
                        hasCompletedOnboarding = false
                    },
                    secondaryButton: .cancel()
                )
            }
        }
    }
}
