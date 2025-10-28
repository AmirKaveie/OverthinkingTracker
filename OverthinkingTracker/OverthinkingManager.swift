//
//  OverthinkingManager.swift
//  OverthinkingTracker
//
//  Created by Mistborn on 2025-10-21.
//

import Foundation
import UserNotifications

class OverthinkingManager: ObservableObject {
    @Published var events: [OverthinkingEvent] = []
    
    private let eventsKey = "overthinking_events"
    
    init() {
        loadEvents()
    }
    
    func addEvent() {
        let newEvent = OverthinkingEvent()
        events.append(newEvent)
        saveEvents()
    }
    
    var totalCount: Int {
        events.count
    }
    
    var totalHoursWasted: Double {
        let totalSeconds = events.reduce(0) { $0 + $1.duration }
        return totalSeconds / 3600.0
    }
    
    var averagePerDay: Double {
        guard !events.isEmpty else { return 0 }
        
        let calendar = Calendar.current
        let dates = events.map { calendar.startOfDay(for: $0.timestamp) }
        let uniqueDays = Set(dates).count
        
        return Double(events.count) / Double(max(uniqueDays, 1))
    }
    
    var mostProductiveWaste: String {
        // Find the hour of day with most overthinking
        guard !events.isEmpty else { return "None yet!" }
        
        let calendar = Calendar.current
        let hours = events.map { calendar.component(.hour, from: $0.timestamp) }
        
        let hourCounts = Dictionary(grouping: hours, by: { $0 })
            .mapValues { $0.count }
            .sorted { $0.value > $1.value }
        
        if let topHour = hourCounts.first {
            let period = topHour.key < 12 ? "AM" : "PM"
            let displayHour = topHour.key == 0 ? 12 : (topHour.key > 12 ? topHour.key - 12 : topHour.key)
            return "\(displayHour):00 \(period) (\(topHour.value) times)"
        }
        
        return "None yet!"
    }
    
    var longestStreak: Int {
        guard !events.isEmpty else { return 0 }
        
        let calendar = Calendar.current
        let sortedEvents = events.sorted { $0.timestamp < $1.timestamp }
        
        var currentStreak = 1
        var maxStreak = 1
        
        for i in 1..<sortedEvents.count {
            let prevDate = calendar.startOfDay(for: sortedEvents[i-1].timestamp)
            let currDate = calendar.startOfDay(for: sortedEvents[i].timestamp)
            
            if let daysDiff = calendar.dateComponents([.day], from: prevDate, to: currDate).day {
                if daysDiff == 1 {
                    currentStreak += 1
                    maxStreak = max(maxStreak, currentStreak)
                } else if daysDiff > 1 {
                    currentStreak = 1
                }
            }
        }
        
        return maxStreak
    }
    
    private func saveEvents() {
        if let encoded = try? JSONEncoder().encode(events) {
            UserDefaults.standard.set(encoded, forKey: eventsKey)
        }
    }
    
    private func loadEvents() {
        if let data = UserDefaults.standard.data(forKey: eventsKey),
           let decoded = try? JSONDecoder().decode([OverthinkingEvent].self, from: data) {
            events = decoded
        }
    }
    
    func schedule3AMNotification() {
        let content = UNMutableNotificationContent()
        content.title = "Still Awake?"
        content.body = "I bet you're thinking about it now! 🤔"
        content.sound = .default
        
        var dateComponents = DateComponents()
        dateComponents.hour = 3
        dateComponents.minute = 0
        
        let trigger = UNCalendarNotificationTrigger(dateMatching: dateComponents, repeats: true)
        let request = UNNotificationRequest(identifier: "3am_overthinking", content: content, trigger: trigger)
        
        UNUserNotificationCenter.current().add(request) { error in
            if let error = error {
                print("Error scheduling notification: \(error)")
            }
        }
    }
    
    func requestNotificationPermission() {
        UNUserNotificationCenter.current().requestAuthorization(options: [.alert, .sound, .badge]) { granted, error in
            if granted {
                self.schedule3AMNotification()
            }
        }
    }
}
