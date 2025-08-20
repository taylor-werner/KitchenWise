import Foundation

enum GoalType: String, Codable {
    case gain
    case maintain
    case lose
}

struct Goal: Codable, Equatable {
    var type: GoalType
    var ratePerWeekKg: Double?
} 