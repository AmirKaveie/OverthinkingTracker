//
//  ContentView.swift
//  OverthinkingTracker
//
//  Created by Mistborn on 2025-10-21.
//

import SwiftUI

struct ContentView: View {
    @StateObject private var manager = OverthinkingManager()
    @State private var showingStats = false
    @State private var showingLeaderboard = false
    @State private var buttonScale: CGFloat = 1.0
    
    var body: some View {
        NavigationView {
            ZStack {
                // Background gradient
                LinearGradient(
                    gradient: Gradient(colors: [Color.red.opacity(0.1), Color.orange.opacity(0.2)]),
                    startPoint: .topLeading,
                    endPoint: .bottomTrailing
                )
                .ignoresSafeArea()
                
                VStack(spacing: 30) {
                    Spacer()
                    
                    // Counter display
                    VStack(spacing: 10) {
                        Text("Overthinking Sessions")
                            .font(.headline)
                            .foregroundColor(.secondary)
                        
                        Text("\(manager.totalCount)")
                            .font(.system(size: 72, weight: .bold, design: .rounded))
                            .foregroundColor(.red)
                    }
                    
                    // Big Red Button
                    Button(action: {
                        withAnimation(.spring(response: 0.3, dampingFraction: 0.5)) {
                            buttonScale = 0.9
                        }
                        
                        manager.addEvent()
                        
                        // Haptic feedback
                        let generator = UIImpactFeedbackGenerator(style: .heavy)
                        generator.impactOccurred()
                        
                        DispatchQueue.main.asyncAfter(deadline: .now() + 0.1) {
                            withAnimation(.spring(response: 0.3, dampingFraction: 0.5)) {
                                buttonScale = 1.0
                            }
                        }
                    }) {
                        VStack(spacing: 15) {
                            Image(systemName: "brain.head.profile")
                                .font(.system(size: 60))
                            
                            Text("I'm overthinking\nagain!")
                                .font(.system(size: 28, weight: .bold, design: .rounded))
                                .multilineTextAlignment(.center)
                        }
                        .foregroundColor(.white)
                        .frame(width: 280, height: 280)
                        .background(
                            Circle()
                                .fill(
                                    LinearGradient(
                                        gradient: Gradient(colors: [Color.red, Color.red.opacity(0.8)]),
                                        startPoint: .topLeading,
                                        endPoint: .bottomTrailing
                                    )
                                )
                                .shadow(color: .red.opacity(0.5), radius: 20, x: 0, y: 10)
                        )
                    }
                    .scaleEffect(buttonScale)
                    
                    Spacer()
                    
                    // Bottom buttons
                    HStack(spacing: 20) {
                        Button(action: {
                            showingStats = true
                        }) {
                            VStack {
                                Image(systemName: "chart.bar.fill")
                                    .font(.title2)
                                Text("Shameful Stats")
                                    .font(.caption)
                            }
                            .foregroundColor(.red)
                            .frame(maxWidth: .infinity)
                            .padding()
                            .background(Color.white)
                            .cornerRadius(15)
                            .shadow(radius: 5)
                        }
                        
                        Button(action: {
                            showingLeaderboard = true
                        }) {
                            VStack {
                                Image(systemName: "list.number")
                                    .font(.title2)
                                Text("Leaderboard")
                                    .font(.caption)
                            }
                            .foregroundColor(.orange)
                            .frame(maxWidth: .infinity)
                            .padding()
                            .background(Color.white)
                            .cornerRadius(15)
                            .shadow(radius: 5)
                        }
                    }
                    .padding(.horizontal)
                    .padding(.bottom, 20)
                }
            }
            .navigationTitle("Overthinking Tracker")
            .navigationBarTitleDisplayMode(.inline)
            .sheet(isPresented: $showingStats) {
                StatisticsView(manager: manager)
            }
            .sheet(isPresented: $showingLeaderboard) {
                LeaderboardView(userCount: manager.totalCount, userHours: manager.totalHoursWasted)
            }
            .onAppear {
                manager.requestNotificationPermission()
            }
        }
    }
}

#Preview {
    ContentView()
}
