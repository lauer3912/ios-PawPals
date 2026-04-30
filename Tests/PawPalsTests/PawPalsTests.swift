import XCTest
@testable import PawPals

final class PawPalsTests: XCTestCase {
    func testPetCreation() throws {
        let pet = Pet(name: "Buddy", species: .dog, breed: "Golden Retriever", birthDate: Date())
        XCTAssertEqual(pet.name, "Buddy")
        XCTAssertEqual(pet.species, .dog)
        XCTAssertEqual(pet.breed, "Golden Retriever")
        XCTAssertEqual(pet.healthScore, 75)
    }

    func testCareTaskCreation() throws {
        let task = CareTask(title: "Morning Walk", category: .walking, scheduledTime: Date(), petId: "test-id")
        XCTAssertEqual(task.title, "Morning Walk")
        XCTAssertEqual(task.category, .walking)
        XCTAssertFalse(task.isCompleted)
    }

    func testCommunityPostCreation() throws {
        let post = CommunityPost(authorName: "Sarah", petName: "Buddy", petType: .dog, caption: "Test caption")
        XCTAssertEqual(post.authorName, "Sarah")
        XCTAssertEqual(post.petName, "Buddy")
        XCTAssertEqual(post.likes, 0)
    }

    func testUserProfileDefaults() throws {
        let profile = UserProfile()
        XCTAssertEqual(profile.level, 1)
        XCTAssertEqual(profile.xp, 0)
        XCTAssertFalse(profile.isPremium)
    }
}