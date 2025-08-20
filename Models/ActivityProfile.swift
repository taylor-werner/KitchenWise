import Foundation

enum SportType: String, Codable {
    case soccer
    case running
    case gym
    case other
}

enum Intensity: String, Codable {
    case low
    case moderate
    case high
}

struct ActivityProfile: Codable, Equatable {
    var sport: SportType
    var sessionsPerWeek: Int
    var averageSessionMinutes: Int
    var intensity: Intensity
} 