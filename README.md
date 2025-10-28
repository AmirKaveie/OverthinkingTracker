# Overthinking Tracker 🧠

An iOS app to help you track (and shame yourself for) all those times you can't stop overthinking!

## Features

### 🔴 Big Red Button
- Tap the massive red button every time you catch yourself overthinking
- Satisfying haptic feedback and animations
- Real-time counter showing your total overthinking sessions

### 📊 Shameful Statistics
View your overthinking habits with brutally honest metrics:
- **Total Time Wasted**: See exactly how many hours you've spent overthinking
- **Average Per Day**: Track your daily overthinking frequency
- **Peak Overthinking Time**: Discover when your brain loves to spiral the most
- **Longest Streak**: How many consecutive days you've been overthinking
- **What You Could Have Done Instead**: Helpful comparisons like "You could have watched X movies" or "Actually solved the problem"

### 🏆 Leaderboard
- Compare yourself with other overthinkers (mock data)
- See your rank among fellow worriers
- Get "encouraging" messages based on your performance
- Special badges for top 3 overthinkers

### 🌙 3AM Notifications
- Receive a friendly reminder at 3AM: "I bet you're thinking about it now! 🤔"
- Because we know you're probably awake overthinking anyway
- Automatic daily notifications (requires permission)

## Technical Details

### Built With
- **SwiftUI**: Modern declarative UI framework
- **UserNotifications**: For those lovely 3AM reminders
- **UserDefaults**: Persistent storage of overthinking events
- **Combine**: Reactive data management

### Architecture
- `Models.swift`: Data models for events and leaderboard entries
- `OverthinkingManager.swift`: Core business logic and data persistence
- `ContentView.swift`: Main screen with the big red button
- `StatisticsView.swift`: Detailed statistics and shameful metrics
- `LeaderboardView.swift`: Competitive overthinking rankings
- `OverthinkingTrackerApp.swift`: App entry point with notification handling

### Data Persistence
- All overthinking events are saved locally using `UserDefaults`
- Each event tracks timestamp and estimated time wasted (default: 5 minutes per session)
- Data persists across app launches

### Notifications
- Scheduled daily at 3AM
- Requires user permission (requested on first launch)
- Handled properly in foreground and background

## How to Use

1. **Open the app** when you catch yourself overthinking
2. **Tap the big red button** - be honest with yourself!
3. **Check your stats** to see how much time you've wasted
4. **View the leaderboard** to feel better (or worse) about yourself
5. **Wait for 3AM** to receive your friendly reminder

## Requirements

- iOS 15.0+
- Xcode 14.0+
- Swift 5.7+

## Installation

1. Open `OverthinkingTracker.xcodeproj` in Xcode
2. Select your target device or simulator
3. Build and run (⌘R)
4. Grant notification permissions when prompted

## Privacy

- All data is stored locally on your device
- No data is shared or sent to external servers
- The leaderboard uses mock data for entertainment purposes

## Future Enhancements

- Export statistics as shareable images
- Custom notification times
- Thought categorization (work, relationships, existential dread, etc.)
- Integration with Health app to track stress
- Real multiplayer leaderboard (if you dare)
- Meditation timer to help stop overthinking

## Disclaimer

This app is meant to be humorous and self-aware. If you're genuinely struggling with anxiety or overthinking, please consider speaking with a mental health professional. 💙

---

Made with 🧠 and a healthy dose of self-deprecating humor
