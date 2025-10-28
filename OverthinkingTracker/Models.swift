//
//  Models.swift
//  OverthinkingTracker
//
//  Created by Mistborn on 2025-10-21.
//

import Foundation

struct OverthinkingEvent: Identifiable, Codable {
    let id: UUID
    let timestamp: Date
    let duration: TimeInterval // estimated time wasted in seconds
    
    init(id: UUID = UUID(), timestamp: Date = Date(), duration: TimeInterval = 300) {
        self.id = id
        self.timestamp = timestamp
        self.duration = duration // default 5 minutes per overthinking session
    }
}

struct LeaderboardEntry: Identifiable {
    let id: UUID
    let username: String
    let overthinkingCount: Int
    let totalHoursWasted: Double
    let rank: Int
    
    init(id: UUID = UUID(), username: String, overthinkingCount: Int, totalHoursWasted: Double, rank: Int) {
        self.id = id
        self.username = username
        self.overthinkingCount = overthinkingCount
        self.totalHoursWasted = totalHoursWasted
        self.rank = rank
    }
}
