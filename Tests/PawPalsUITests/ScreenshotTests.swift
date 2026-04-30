import XCTest

final class ScreenshotTests: XCTestCase {
    var app: XCUIApplication!

    override func setUp() {
        super.setUp()
        continueAfterFailure = false
        app = XCUIApplication()
        app.launch()
    }

    override func tearDown() {
        super.tearDown()
    }

    func testScreenshotHome() {
        let tabBar = app.tabBars.firstMatch
        let tabButtons = tabBar.buttons.allElementsBoundByIndex

        if tabButtons.count >= 1, tabButtons[0].exists && tabButtons[0].isHittable {
            tabButtons[0].tap()
        }
        sleep(2)

        let attachment = XCTAttachment(screenshot: app.windows.firstMatch.screenshot(), quality: .high)
        attachment.name = "Home"
        add(attachment)
    }

    func testScreenshotPets() {
        let tabBar = app.tabBars.firstMatch
        let tabButtons = tabBar.buttons.allElementsBoundByIndex

        if tabButtons.count >= 2, tabButtons[1].exists && tabButtons[1].isHittable {
            tabButtons[1].tap()
        } else {
            tabBar.buttons["Pets"].firstMatch.tap()
        }
        sleep(2)

        let attachment = XCTAttachment(screenshot: app.windows.firstMatch.screenshot(), quality: .high)
        attachment.name = "Pets"
        add(attachment)
    }

    func testScreenshotTasks() {
        let tabBar = app.tabBars.firstMatch
        let tabButtons = tabBar.buttons.allElementsBoundByIndex

        if tabButtons.count >= 3, tabButtons[2].exists && tabButtons[2].isHittable {
            tabButtons[2].tap()
        } else {
            tabBar.buttons["Tasks"].firstMatch.tap()
        }
        sleep(2)

        let attachment = XCTAttachment(screenshot: app.windows.firstMatch.screenshot(), quality: .high)
        attachment.name = "Tasks"
        add(attachment)
    }

    func testScreenshotCommunity() {
        let tabBar = app.tabBars.firstMatch
        let tabButtons = tabBar.buttons.allElementsBoundByIndex

        if tabButtons.count >= 4, tabButtons[3].exists && tabButtons[3].isHittable {
            tabButtons[3].tap()
        } else {
            tabBar.buttons["Community"].firstMatch.tap()
        }
        sleep(2)

        let attachment = XCTAttachment(screenshot: app.windows.firstMatch.screenshot(), quality: .high)
        attachment.name = "Community"
        add(attachment)
    }

    func testScreenshotProfile() {
        let tabBar = app.tabBars.firstMatch
        let tabButtons = tabBar.buttons.allElementsBoundByIndex

        if tabButtons.count >= 5, tabButtons[4].exists && tabButtons[4].isHittable {
            tabButtons[4].tap()
        } else {
            tabBar.buttons["Profile"].firstMatch.tap()
        }
        sleep(2)

        let attachment = XCTAttachment(screenshot: app.windows.firstMatch.screenshot(), quality: .high)
        attachment.name = "Profile"
        add(attachment)
    }
}