//
//  CustomerStoreTests.swift
//  ios-swift-collapsible-table-sectionTests
//

import XCTest
@testable import ios_swift_collapsible_table_section

class CustomerStoreTests: XCTestCase {
    
    // MARK: - addCustomer success
    
    func testAddCustomer_success() throws {
        // Arrange
        let store = CustomerStore()
        
        // Act
        try store.addCustomer(name: "Jane Doe", email: "jane@example.com")
        
        // Assert
        XCTAssertEqual(store.customers.count, 1)
        XCTAssertEqual(store.customers[0].name, "Jane Doe")
        XCTAssertEqual(store.customers[0].email, "jane@example.com")
    }
    
    // MARK: - duplicate email (@JAMES_AGENTIC_CRITERIA #5, #9)
    
    func testAddCustomer_duplicateEmail_rejected() throws {
        // Arrange
        let store = CustomerStore()
        try store.addCustomer(name: "John", email: "john@example.com")
        
        // Act & Assert — case-insensitive duplicate must throw duplicateEmail
        XCTAssertThrowsError(try store.addCustomer(name: "Johnny", email: "John@example.com")) { error in
            XCTAssertEqual(error as? CustomerStoreError, .duplicateEmail)
        }
        XCTAssertEqual(store.customers.count, 1)
    }
    
    // MARK: - empty name validation
    
    func testAddCustomer_emptyName_rejected() {
        // Arrange
        let store = CustomerStore()
        
        // Act & Assert
        XCTAssertThrowsError(try store.addCustomer(name: "   ", email: "test@example.com")) { error in
            XCTAssertEqual(error as? CustomerStoreError, .emptyName)
        }
        XCTAssertTrue(store.customers.isEmpty)
    }
    
    // MARK: - invalid email (@JAMES_AGENTIC_CRITERIA #4, #9)
    
    func testAddCustomer_invalidEmail_rejected() {
        // Arrange
        let store = CustomerStore()
        
        // Act & Assert — email without @ must throw invalidEmail
        XCTAssertThrowsError(try store.addCustomer(name: "Jane", email: "not-an-email")) { error in
            XCTAssertEqual(error as? CustomerStoreError, .invalidEmail)
        }
        XCTAssertTrue(store.customers.isEmpty)
    }
    
}
