import Foundation

struct Pet: Codable, Identifiable {
    var id: String = UUID().uuidString
    var name: String
    var species: PetSpecies
    var breed: String
    var birthDate: Date
    var photoData: Data?
    var weightHistory: [WeightEntry] = []
    var healthScore: Int = 75
    var isSpayedNeutered: Bool = false
    var microchipID: String = ""
    var vetNotes: String = ""
    var createdAt: Date = Date()
}

enum PetSpecies: String, Codable, CaseIterable {
    case dog = "Dog"
    case cat = "Cat"
    case bird = "Bird"
    case rabbit = "Rabbit"
    case fish = "Fish"
    case hamster = "Hamster"
    case other = "Other"

    var icon: String {
        switch self {
        case .dog: return "dog.fill"
        case .cat: return "cat.fill"
        case .bird: return "bird.fill"
        case .rabbit: return "hare.fill"
        case .fish: return "fish.fill"
        case .hamster: return "hare"
        case .other: return "pawprint.fill"
        }
    }
}

struct WeightEntry: Codable {
    var date: Date
    var weight: Double
}

struct CareTask: Codable, Identifiable {
    var id: String = UUID().uuidString
    var title: String
    var category: TaskCategory
    var scheduledTime: Date
    var petId: String
    var isCompleted: Bool = false
    var notes: String = ""
}

enum TaskCategory: String, Codable, CaseIterable {
    case feeding = "Feeding"
    case walking = "Walking"
    case grooming = "Grooming"
    case medication = "Medication"
    case play = "Play"
    case vet = "Vet Visit"

    var icon: String {
        switch self {
        case .feeding: return "fork.knife"
        case .walking: return "figure.walk"
        case .grooming: return "brush.fill"
        case .medication: return "pills.fill"
        case .play: return "play.fill"
        case .vet: return "stethoscope"
        }
    }
}

struct CommunityPost: Codable, Identifiable {
    var id: String = UUID().uuidString
    var authorName: String
    var authorAvatar: Data?
    var petName: String
    var petType: PetSpecies
    var imageData: Data?
    var caption: String
    var likes: Int = 0
    var comments: Int = 0
    var timestamp: Date = Date()
}

struct UserProfile: Codable {
    var name: String = ""
    var avatarData: Data?
    var level: Int = 1
    var xp: Int = 0
    var totalTasksCompleted: Int = 0
    var streakDays: Int = 0
    var petsOwned: Int = 0
    var isPremium: Bool = false
}