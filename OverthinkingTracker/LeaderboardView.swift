//
//  LeaderboardView.swift
//  OverthinkingTracker
//
//  Created by Mistborn on 2025-10-21.
//

import SwiftUI

struct LeaderboardView: View {
    @Environment(\.dismiss) var dismiss
    let userCount: Int
    let userHours: Double
    
    var leaderboardData: [LeaderboardEntry] {
        // Generate mock leaderboard data
        let mockUsers = [
            ("Sarah", 342, 171.0),
            ("Mike", 298, 149.0),
            ("Jessica", 276, 138.0),
            ("David", 251, 125.5),
            ("Emily", 234, 117.0),
            ("Alex", 198, 99.0),
            ("Chris", 187, 93.5),
            ("Taylor", 165, 82.5),
            ("Jordan", 143, 71.5),
            ("Sam", 128, 64.0)
        ]
        
        var entries = mockUsers.enumerated().map { index, user in
            LeaderboardEntry(
                username: user.0,
                overthinkingCount: user.1,
                totalHoursWasted: user.2,
                rank: index + 1
            )
        }
        
        // Insert user into leaderboard
        let userEntry = LeaderboardEntry(
            username: "You",
            overthinkingCount: userCount,
            totalHoursWasted: userHours,
            rank: 0
        )
        
        // Find where user ranks
        if let insertIndex = entries.firstIndex(where: { $0.overthinkingCount < userCount }) {
            // Update ranks
            entries = entries.map { entry in
                LeaderboardEntry(
                    username: entry.username,
                    overthinkingCount: entry.overthinkingCount,
                    totalHoursWasted: entry.totalHoursWasted,
                    rank: entry.rank >= insertIndex + 1 ? entry.rank + 1 : entry.rank
                )
            }
            entries.insert(
                LeaderboardEntry(
                    username: "You",
                    overthinkingCount: userCount,
                    totalHoursWasted: userHours,
                    rank: insertIndex + 1
                ),
                at: insertIndex
            )
        } else {
            entries.append(
                LeaderboardEntry(
                    username: "You",
                    overthinkingCount: userCount,
                    totalHoursWasted: userHours,
                    rank: entries.count + 1
                )
            )
        }
        
        return entries
    }
    
    var body: some View {
        NavigationView {
            ZStack {
                Color(.systemGroupedBackground)
                    .ignoresSafeArea()
                
                VStack(spacing: 0) {
                    // Header
                    VStack(spacing: 10) {
                        Image(systemName: "trophy.fill")
                            .font(.system(size: 50))
                            .foregroundColor(.yellow)
                        
                        Text("Overthinking Leaderboard")
                            .font(.title2)
                            .fontWeight(.bold)
                        
                        Text("You're not alone in this")
                            .font(.subheadline)
                            .foregroundColor(.secondary)
                    }
                    .padding(.vertical, 20)
                    
                    // Leaderboard list
                    ScrollView {
                        LazyVStack(spacing: 12) {
                            ForEach(leaderboardData) { entry in
                                LeaderboardRow(entry: entry, isUser: entry.username == "You")
                            }
                        }
                        .padding()
                    }
                }
            }
            .navigationTitle("Leaderboard")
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

struct LeaderboardRow: View {
    let entry: LeaderboardEntry
    let isUser: Bool
    
    var rankColor: Color {
        switch entry.rank {
        case 1: return .yellow
        case 2: return .gray
        case 3: return .orange
        default: return .blue
        }
    }
    
    var rankIcon: String {
        switch entry.rank {
        case 1: return "crown.fill"
        case 2: return "medal.fill"
        case 3: return "medal.fill"
        default: return "\(entry.rank).circle.fill"
        }
    }
    
    var encouragementText: String {
        if isUser {
            switch entry.rank {
            case 1:
                return "Congrats! You're the worst! 🎉"
            case 2...3:
                return "So close to being #1! Keep overthinking!"
            case 4...5:
                return "Top 5! Your anxiety is showing!"
            case 6...10:
                return "Not bad, but you can do worse!"
            default:
                return "At least you're trying!"
            }
        }
        return ""
    }
    
    var body: some View {
        VStack(spacing: 0) {
            HStack(spacing: 15) {
                // Rank badge
                ZStack {
                    Circle()
                        .fill(rankColor.opacity(0.2))
                        .frame(width: 50, height: 50)
                    
                    if entry.rank <= 3 {
                        Image(systemName: rankIcon)
                            .font(.title2)
                            .foregroundColor(rankColor)
                    } else {
                        Text("\(entry.rank)")
                            .font(.title3)
                            .fontWeight(.bold)
                            .foregroundColor(rankColor)
                    }
                }
                
                // User info
                VStack(alignment: .leading, spacing: 4) {
                    Text(entry.username)
                        .font(.headline)
                        .foregroundColor(isUser ? .red : .primary)
                    
                    HStack(spacing: 15) {
                        Label("\(entry.overthinkingCount)", systemImage: "brain.head.profile")
                            .font(.caption)
                            .foregroundColor(.secondary)
                        
                        Label(String(format: "%.1fh", entry.totalHoursWasted), systemImage: "clock")
                            .font(.caption)
                            .foregroundColor(.secondary)
                    }
                }
                
                Spacer()
                
                // Trophy for top 3
                if entry.rank <= 3 {
                    Image(systemName: "trophy.fill")
                        .foregroundColor(rankColor)
                        .font(.title3)
                }
            }
            .padding()
            .background(isUser ? Color.red.opacity(0.1) : Color.white)
            .cornerRadius(15)
            .overlay(
                RoundedRectangle(cornerRadius: 15)
                    .stroke(isUser ? Color.red : Color.clear, lineWidth: 2)
            )
            .shadow(color: isUser ? Color.red.opacity(0.3) : Color.black.opacity(0.1), radius: 5, x: 0, y: 2)
            
            // Encouragement text for user
            if isUser && !encouragementText.isEmpty {
                Text(encouragementText)
                    .font(.caption)
                    .foregroundColor(.red)
                    .padding(.top, 5)
            }
        }
    }
}

#Preview {
    LeaderboardView(userCount: 47, userHours: 23.5)
}
