//
//  ProfessorToDoUITests.swift
//  ProfessorToDoUITests
//
//  Created by Gabriela Sanchez on 10/11/25.
//

import XCTest

final class ProfessorToDoUITests: XCTestCase {

    let app = XCUIApplication()

    override func setUpWithError() throws {
        // In UI testing it is usually best to stop immediately when a failure occurs.
        continueAfterFailure = false
        // Start the app
        app.launch()
    }

    override func tearDownWithError() throws {
        // Clean up after each test
    }
    // MARK: MDI 1115 - 4
    func testLaunchInEnglish() {
        app.launchArguments = ["-AppleLanguages", "(en)"]
        app.launch()
        let header = app.staticTexts["Who is working today?"]
        
        XCTAssertTrue(header.exists, "The English header 'Who is working today?' was not found.")
    }
    
    func testLaunchInSpanish() {
        app.launchArguments = ["-AppleLanguages", "(es)"]
        app.launch()
        
        let spanishHeader = app.staticTexts["¿Quién está trabajando hoy?"]
        
        XCTAssertTrue(spanishHeader.waitForExistence(timeout: 2), "The Spanish header '¿Quién está trabajando hoy?' was not found.")
    }
    
    func testNewGroupSheetLocalization() {
        app.launchArguments = ["-AppleLanguages", "(es)"]
        app.launch()
        
        let firstProfile = app.buttons.firstMatch
        if firstProfile.exists {
            firstProfile.tap()
            
            let addButton = app.buttons["Add"]
            if addButton.waitForExistence(timeout: 2) {
                addButton.tap()
                
                XCTAssertTrue(app.staticTexts["Nombre del Grupo"].exists)
                
                XCTAssertTrue(app.staticTexts["Seleccionar Icono"].exists)
            }
        }
    }
    
    // MARK: 117 - 1
    func testFullUserFlow() throws {
            // 1. Select the "Professor" Profile from ContentView
            let professorCard = app.buttons["profileCard_Professor"]
            XCTAssertTrue(professorCard.waitForExistence(timeout: 5), "The Professor profile card should exist.")
            professorCard.tap()

            // 2. Verify we are on the Dashboard and tap "Add Group"
            let addGroupButton = app.buttons["addGroupButton"]
            XCTAssertTrue(addGroupButton.waitForExistence(timeout: 5), "The Add Group button should be visible on the Dashboard.")
            addGroupButton.tap()

            // 3. Fill out the New Group View
            let groupNameField = app.textFields["newGroupNameField"]
            XCTAssertTrue(groupNameField.exists, "The Group Name text field should be present.")
            groupNameField.tap()
            groupNameField.typeText("Work Project")

            // Select an icon (e.g., the graduation cap)
            let iconButton = app.buttons["iconSelect_graduationcap.fill"]
            if iconButton.exists {
                iconButton.tap()
            }

            // Tap Save
            let saveGroupButton = app.buttons["saveGroupButton"]
            saveGroupButton.tap()

            // 4. Verify the group was created and select it
            let newGroupRow = app.buttons["groupRow_Work Project"]
            XCTAssertTrue(newGroupRow.waitForExistence(timeout: 5), "The new group 'Work Project' should appear in the sidebar.")
            newGroupRow.tap()

            // 5. Add a Task inside the group
            let addTaskButton = app.buttons["addTaskButton"]
            XCTAssertTrue(addTaskButton.exists, "The Add Task button should be available in the detail view.")
            addTaskButton.tap()

            // Type the task title
            let taskTextField = app.textFields.firstMatch
            taskTextField.tap()
            taskTextField.typeText("Finish UI Tests")
            
            // Dismiss keyboard if necessary
            app.keyboards.buttons["Return"].tap()

            // 6. Toggle Task Completion
            let completionToggle = app.images["taskCompletionToggle_Finish UI Tests"]
            XCTAssertTrue(completionToggle.exists, "The task completion toggle should exist.")
            completionToggle.tap()

            // 7. Navigate back to Home
            let backButton = app.buttons["backToHomeButton"]
            XCTAssertTrue(backButton.exists, "The back button to return to Profile selection should exist.")
            backButton.tap()
            
            // Verify we are back at the Welcome screen
            let welcomeText = app.staticTexts["Who is working today?"]
            XCTAssertTrue(welcomeText.exists, "Should be back on the profile selection screen.")
        }

        func testCancelGroupCreation() throws {
            // Select Professor
            app.buttons["profileCard_Professor"].tap()
            
            // Open Add Group
            app.buttons["addGroupButton"].tap()
            
            // Tap Cancel
            let cancelButton = app.buttons["cancelGroupButton"]
            XCTAssertTrue(cancelButton.exists)
            cancelButton.tap()
            
            // Verify we are back on Dashboard without the new group
            XCTAssertTrue(app.buttons["addGroupButton"].exists)
        }
    }

