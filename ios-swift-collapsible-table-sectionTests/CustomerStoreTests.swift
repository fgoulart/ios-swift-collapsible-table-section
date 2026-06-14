//
//  CustomerStoreTests.swift
//  ios-swift-collapsible-table-sectionTests
//

import XCTest
@testable import ios_swift_collapsible_table_section

class CustomerStoreTests: XCTestCase {

    func testAddCustomer_success() throws {
        let store = CustomerStore()
        try store.addCustomer(name: "Jane Doe", email: "jane@example.com")
        XCTAssertEqual(store.customers.count, 1)
        XCTAssertEqual(store.customers[0].name, "Jane Doe")
        XCTAssertEqual(store.customers[0].email, "jane@example.com")
    }

    func testAddCustomer_duplicateEmail_rejected() throws {
        let store = CustomerStore()
        try store.addCustomer(name: "John", email: "john@example.com")
        XCTAssertThrowsError(try store.addCustomer(name: "Johnny", email: "John@example.com")) { error in
            XCTAssertEqual(error as? CustomerStoreError, .duplicateEmail)
        }
        XCTAssertEqual(store.customers.count, 1)
    }

    func testAddCustomer_emptyName_rejected() {
        let store = CustomerStore()
        XCTAssertThrowsError(try store.addCustomer(name: "   ", email: "test@example.com")) { error in
            XCTAssertEqual(error as? CustomerStoreError, .emptyName)
        }
        XCTAssertTrue(store.customers.isEmpty)
    }

    func testAddCustomer_invalidEmail_rejected() {
        let store = CustomerStore()
        XCTAssertThrowsError(try store.addCustomer(name: "Jane", email: "not-an-email")) { error in
            XCTAssertEqual(error as? CustomerStoreError, .invalidEmail)
        }
        XCTAssertTrue(store.customers.isEmpty)
    }
}
