//
//  OnboardingView.swift
//  WellnessSignalAtlas
//
//  Created by Simon Bakhanets on 14.02.2026.
//

import SwiftUI

struct OnboardingView: View {
    @AppStorage("hasCompletedOnboarding") private var hasCompletedOnboarding = false
    @State private var currentPage = 0
    
    let pages: [OnboardingPage] = [
        OnboardingPage(
            icon: "heart.text.square.fill",
            title: "Track Your Symptoms",
            description: "Log and monitor symptoms over time with visual charts and insights",
            color: Theme.primaryGreen
        ),
        OnboardingPage(
            icon: "sparkles",
            title: "Get Health Insights",
            description: "Receive personalized insights and recommendations based on your data",
            color: Theme.secondaryBlue
        ),
        OnboardingPage(
            icon: "bubble.left.and.bubble.right.fill",
            title: "Join the Community",
            description: "Share experiences and learn from others on their wellness journey",
            color: Theme.warningOrange
        ),
        OnboardingPage(
            icon: "target",
            title: "Achieve Your Goals",
            description: "Set health goals and earn badges as you make progress",
            color: Theme.successGreen
        )
    ]
    
    var body: some View {
        ZStack {
            Theme.backgroundColor.ignoresSafeArea()
            
            VStack(spacing: 0) {
                // Page Indicator
                HStack(spacing: Theme.spacing8) {
                    ForEach(0..<pages.count, id: \.self) { index in
                        Circle()
                            .fill(index == currentPage ? Theme.primaryGreen : Theme.textSecondary.opacity(0.3))
                            .frame(width: 8, height: 8)
                            .animation(.spring(), value: currentPage)
                    }
                }
                .padding(.top, Theme.spacing24)
                
                // Content
                TabView(selection: $currentPage) {
                    ForEach(0..<pages.count, id: \.self) { index in
                        OnboardingPageView(page: pages[index])
                            .tag(index)
                    }
                }
                .tabViewStyle(.page(indexDisplayMode: .never))
                
                // Bottom Button
                VStack(spacing: Theme.spacing16) {
                    if currentPage == pages.count - 1 {
                        Button(action: {
                            withAnimation {
                                hasCompletedOnboarding = true
                            }
                        }) {
                            Text("Get Started")
                                .font(Theme.headline())
                                .foregroundColor(.white)
                                .frame(maxWidth: .infinity)
                                .padding(Theme.spacing16)
                                .background(Theme.primaryGreen)
                                .cornerRadius(Theme.cornerRadiusMedium)
                        }
                        .transition(.scale)
                    } else {
                        HStack(spacing: Theme.spacing16) {
                            Button(action: {
                                withAnimation {
                                    hasCompletedOnboarding = true
                                }
                            }) {
                                Text("Skip")
                                    .font(Theme.subheadline())
                                    .foregroundColor(Theme.textSecondary)
                                    .padding(Theme.spacing16)
                            }
                            
                            Spacer()
                            
                            Button(action: {
                                withAnimation {
                                    currentPage += 1
                                }
                            }) {
                                HStack {
                                    Text("Next")
                                        .font(Theme.headline())
                                    Image(systemName: "arrow.right")
                                }
                                .foregroundColor(.white)
                                .padding(.horizontal, Theme.spacing24)
                                .padding(.vertical, Theme.spacing16)
                                .background(Theme.primaryGreen)
                                .cornerRadius(Theme.cornerRadiusMedium)
                            }
                        }
                    }
                }
                .padding(.horizontal, Theme.spacing24)
                .padding(.bottom, Theme.spacing24)
            }
        }
    }
}

struct OnboardingPage {
    let icon: String
    let title: String
    let description: String
    let color: Color
}

struct OnboardingPageView: View {
    let page: OnboardingPage
    @State private var isAnimating = false
    
    var body: some View {
        VStack(spacing: Theme.spacing32) {
            Spacer()
            
            // Icon
            Image(systemName: page.icon)
                .font(.system(size: 100))
                .foregroundColor(page.color)
                .scaleEffect(isAnimating ? 1.0 : 0.5)
                .opacity(isAnimating ? 1.0 : 0.0)
                .animation(.spring(response: 0.6, dampingFraction: 0.7), value: isAnimating)
            
            // Title
            Text(page.title)
                .font(Theme.largeTitle())
                .foregroundColor(Theme.textPrimary)
                .multilineTextAlignment(.center)
                .padding(.horizontal, Theme.spacing32)
                .offset(y: isAnimating ? 0 : 20)
                .opacity(isAnimating ? 1.0 : 0.0)
                .animation(.spring(response: 0.6, dampingFraction: 0.7).delay(0.1), value: isAnimating)
            
            // Description
            Text(page.description)
                .font(Theme.body())
                .foregroundColor(Theme.textSecondary)
                .multilineTextAlignment(.center)
                .padding(.horizontal, Theme.spacing32)
                .offset(y: isAnimating ? 0 : 20)
                .opacity(isAnimating ? 1.0 : 0.0)
                .animation(.spring(response: 0.6, dampingFraction: 0.7).delay(0.2), value: isAnimating)
            
            Spacer()
        }
        .onAppear {
            isAnimating = true
        }
    }
}
