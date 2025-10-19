import Foundation
import SwiftUI

// MARK: - Enums representing fixed option sets

enum WateringFrequency: CaseIterable, Codable, Equatable, Hashable, Identifiable {
    case everyDay, every2Days, every3Days, onceAWeek, every10Days, every2Weeks
    
    var id: String { title }
    
    var title: String {
        switch self {
        case .everyDay: return "Every day"
        case .every2Days: return "Every 2 days"
        case .every3Days: return "Every 3 days"
        case .onceAWeek: return "Once a week"
        case .every10Days: return "Every 10 days"
        case .every2Weeks: return "Every 2 weeks"
        }
    }
}

enum RoomLocation: CaseIterable, Codable, Equatable, Hashable, Identifiable {
    case bedroom, livingRoom, kitchen, balcony, bathroom
    
    var id: String { title }
    
    var title: String {
        switch self {
        case .bedroom: return "Bedroom"
        case .livingRoom: return "Living Room"
        case .kitchen: return "Kitchen"
        case .balcony: return "Balcony"
        case .bathroom: return "Bathroom"
        }
    }
}

enum LightLevel: CaseIterable, Codable, Equatable, Hashable, Identifiable {
    case fullSun, partialSun, lowLight
    
    var id: String { title }
    
    var title: String {
        switch self {
        case .fullSun: return "Full Sun"
        case .partialSun: return "Partial Sun"
        case .lowLight: return "Low Light"
        }
    }
}

enum WaterAmount: CaseIterable, Codable, Equatable, Hashable, Identifiable {
    case ml20to50, ml50to100, ml100to200, ml200to300
    
    var id: String { title }
    
    var title: String {
        switch self {
        case .ml20to50: return "20-50 ml"
        case .ml50to100: return "50-100 ml"
        case .ml100to200: return "100-200 ml"
        case .ml200to300: return "200-300 ml"
        }
    }
}

// MARK: - Model

struct PlantReminder: Identifiable, Codable, Equatable {
    let id: UUID
    var name: String
    var room: RoomLocation
    var light: LightLevel
    var waterAmount: WaterAmount
    var frequency: WateringFrequency
    
    // Tracks completion for the current day
    var lastWateredAt: Date?
    
    init(
        id: UUID = UUID(),
        name: String,
        room: RoomLocation,
        light: LightLevel,
        waterAmount: WaterAmount,
        frequency: WateringFrequency,
        lastWateredAt: Date? = nil
    ) {
        self.id = id
        self.name = name
        self.room = room
        self.light = light
        self.waterAmount = waterAmount
        self.frequency = frequency
        self.lastWateredAt = lastWateredAt
    }
    
    var isWateredToday: Bool {
        guard let lastWateredAt else { return false }
        return Calendar.current.isDateInToday(lastWateredAt)
    }
}
