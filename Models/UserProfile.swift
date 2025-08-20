import Foundation

struct UserProfile: Codable, Equatable {
    var id: UUID = UUID()
    var ageYears: Int
    var sex: Sex
    var heightCm: Int
    var weightKg: Double
    var localeIdentifier: String
}

enum Sex: String, Codable {
    case male
    case female
    case other
} 