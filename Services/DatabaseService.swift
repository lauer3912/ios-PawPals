import Foundation

class DatabaseService {
    static let shared = DatabaseService()
    private let defaults = UserDefaults.standard

    private enum Keys {
        static let pets = "pawpals_pets"
        static let tasks = "pawpals_tasks"
        static let posts = "pawpals_posts"
        static let user = "pawpals_user"
    }

    private init() {}

    // MARK: - Pets
    func savePets(_ pets: [Pet]) {
        if let data = try? JSONEncoder().encode(pets) { defaults.set(data, forKey: Keys.pets) }
    }

    func loadPets() -> [Pet] {
        guard let data = defaults.data(forKey: Keys.pets),
              let pets = try? JSONDecoder().decode([Pet].self, from: data) else { return [] }
        return pets
    }

    func addPet(_ pet: Pet) {
        var pets = loadPets()
        pets.append(pet)
        savePets(pets)
    }

    // MARK: - Tasks
    func saveTasks(_ tasks: [CareTask]) {
        if let data = try? JSONEncoder().encode(tasks) { defaults.set(data, forKey: Keys.tasks) }
    }

    func loadTasks() -> [CareTask] {
        guard let data = defaults.data(forKey: Keys.tasks),
              let tasks = try? JSONDecoder().decode([CareTask].self, from: data) else { return [] }
        return tasks
    }

    func completeTask(id: String) {
        var tasks = loadTasks()
        if let index = tasks.firstIndex(where: { $0.id == id }) {
            tasks[index].isCompleted = true
            saveTasks(tasks)
            updateStreak()
        }
    }

    // MARK: - User Profile
    func saveUserProfile(_ profile: UserProfile) {
        if let data = try? JSONEncoder().encode(profile) { defaults.set(data, forKey: Keys.user) }
    }

    func loadUserProfile() -> UserProfile {
        guard let data = defaults.data(forKey: Keys.user),
              let profile = try? JSONDecoder().decode(UserProfile.self, from: data) else { return UserProfile() }
        return profile
    }

    // MARK: - Streak
    func updateStreak() {
        let today = Calendar.current.startOfDay(for: Date())
        let lastDate = defaults.object(forKey: "pawpals_streak_date") as? Date
        var profile = loadUserProfile()

        if let lastDay = lastDate {
            let diff = Calendar.current.dateComponents([.day], from: Calendar.current.startOfDay(for: lastDay), to: today).day ?? 0
            if diff == 1 { profile.streakDays += 1 }
            else if diff > 1 { profile.streakDays = 1 }
        } else {
            profile.streakDays = 1
        }
        saveUserProfile(profile)
        defaults.set(today, forKey: "pawpals_streak_date")
    }

    // MARK: - Sample Data
    func createSampleDataIfNeeded() {
        if loadPets().isEmpty {
            let dog = Pet(name: "Max", species: .dog, breed: "Golden Retriever", birthDate: Date().addingTimeInterval(-2 * 365 * 24 * 60 * 60), healthScore: 92)
            let cat = Pet(name: "Luna", species: .cat, breed: "British Shorthair", birthDate: Date().addingTimeInterval(-1 * 365 * 24 * 60 * 60), healthScore: 88)
            savePets([dog, cat])
        }

        if loadTasks().isEmpty {
            let pets = loadPets()
            guard let firstPet = pets.first else { return }
            let today = Date()
            let tasks = [
                CareTask(title: "Morning Walk", category: .walking, scheduledTime: Calendar.current.date(bySettingHour: 8, minute: 0, second: 0, of: today)!, petId: firstPet.id),
                CareTask(title: "Breakfast", category: .feeding, scheduledTime: Calendar.current.date(bySettingHour: 9, minute: 0, second: 0, of: today)!, petId: firstPet.id),
                CareTask(title: "Evening Walk", category: .walking, scheduledTime: Calendar.current.date(bySettingHour: 18, minute: 0, second: 0, of: today)!, petId: firstPet.id)
            ]
            saveTasks(tasks)
        }
    }
}