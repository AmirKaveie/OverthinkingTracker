//
//  StatisticsView.swift
//  OverthinkingTracker
//
//  Created by Mistborn on 2025-10-21.
//

import SwiftUI

struct StatisticsView: View {
    @ObservedObject var manager: OverthinkingManager
    @Environment(\.dismiss) var dismiss
    
    var body: some View {
        NavigationView {
            ScrollView {
                VStack(spacing: 25) {
                    // Header
                    VStack(spacing: 10) {
                        Image(systemName: "chart.line.downtrend.xyaxis")
                            .font(.system(size: 60))
                            .foregroundColor(.red)
                        
                        Text("Your Shameful Statistics")
                            .font(.title2)
                            .fontWeight(.bold)
                        
                        Text("Time you'll never get back")
                            .font(.subheadline)
                            .foregroundColor(.secondary)
                    }
                    .padding(.top, 20)
                    
                    // Main stats cards
                    VStack(spacing: 15) {
                        StatCard(
                            title: "Total Time Wasted",
                            value: String(format: "%.1f hours", manager.totalHoursWasted),
                            subtitle: "That's \(Int(manager.totalHoursWasted * 60)) minutes of your life",
                            icon: "clock.fill",
                            color: .red
                        )
                        
                        StatCard(
                            title: "Overthinking Sessions",
                            value: "\(manager.totalCount)",
                            subtitle: manager.totalCount > 0 ? "You really need to chill" : "Start tracking your overthinking!",
                            icon: "brain.head.profile",
                            color: .orange
                        )
                        
                        StatCard(
                            title: "Average Per Day",
                            value: String(format: "%.1f times", manager.averagePerDay),
                            subtitle: manager.averagePerDay > 5 ? "That's... concerning" : "Could be worse!",
                            icon: "calendar",
                            color: .purple
                        )
                        
                        StatCard(
                            title: "Peak Overthinking Time",
                            value: manager.mostProductiveWaste,
                            subtitle: "Your brain's favorite time to spiral",
                            icon: "clock.badge.exclamationmark",
                            color: .blue
                        )
                        
                        StatCard(
                            title: "Longest Streak",
                            value: "\(manager.longestStreak) days",
                            subtitle: manager.longestStreak > 7 ? "Consistency is key... right?" : "Keep it up! (or don't)",
                            icon: "flame.fill",
                            color: .pink
                        )
                        
                        // Comparative stats
                        if manager.totalHoursWasted > 0 {
                            VStack(spacing: 15) {
                                Text("In that time, you could have:")
                                    .font(.headline)
                                    .padding(.top, 10)
                                
                                ComparisonCard(
                                    text: "Watched \(Int(manager.totalHoursWasted / 2)) movies",
                                    icon: "film"
                                )
                                
                                ComparisonCard(
                                    text: "Read \(Int(manager.totalHoursWasted / 3)) books",
                                    icon: "book"
                                )
                                
                                ComparisonCard(
                                    text: "Learned a new skill",
                                    icon: "graduationcap"
                                )
                                
                                ComparisonCard(
                                    text: "Actually solved the problem",
                                    icon: "checkmark.circle"
                                )
                            }
                        }
                    }
                    .padding(.horizontal)
                    .padding(.bottom, 30)
                }
            }
            .background(Color(.systemGroupedBackground))
            .navigationTitle("Statistics")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button("Done") {
                        dismiss()
                    }
                }
            }
        }
    }
}

struct StatCard: View {
    let title: String
    let value: String
    let subtitle: String
    let icon: String
    let color: Color
    
    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            HStack {
                Image(systemName: icon)
                    .font(.title2)
                    .foregroundColor(color)
                
                Text(title)
                    .font(.headline)
                    .foregroundColor(.secondary)
                
                Spacer()
            }
            
            Text(value)
                .font(.system(size: 32, weight: .bold, design: .rounded))
                .foregroundColor(color)
            
            Text(subtitle)
                .font(.subheadline)
                .foregroundColor(.secondary)
        }
        .padding()
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(Color.white)
        .cornerRadius(15)
        .shadow(color: color.opacity(0.2), radius: 8, x: 0, y: 4)
    }
}

struct ComparisonCard: View {
    let text: String
    let icon: String
    
    var body: some View {
        HStack {
            Image(systemName: icon)
                .font(.title3)
                .foregroundColor(.gray)
                .frame(width: 30)
            
            Text(text)
                .font(.body)
            
            Spacer()
        }
        .padding()
        .background(Color.white)
        .cornerRadius(10)
    }
}

#Preview {
    StatisticsView(manager: OverthinkingManager())
}
