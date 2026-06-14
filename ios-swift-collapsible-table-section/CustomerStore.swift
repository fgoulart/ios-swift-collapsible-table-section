//
//  CustomerStore.swift
//  ios-swift-collapsible-table-section
//

import Foundation

enum CustomerStoreError: Error, Equatable {
    case duplicateEmail
    case emptyName
    case invalidEmail
}

class CustomerStore {

    private(set) var customers: [Customer] = []

    func addCustomer(name: String, email: String) throws {
        let trimmedName = name.trimmingCharacters(in: .whitespacesAndNewlines)
        let trimmedEmail = email.trimmingCharacters(in: .whitespacesAndNewlines)

        guard !trimmedName.isEmpty else {
            throw CustomerStoreError.emptyName
        }

        guard trimmedEmail.contains("@") else {
            throw CustomerStoreError.invalidEmail
        }

        let normalizedEmail = trimmedEmail.lowercased()
        let hasDuplicate = customers.contains { $0.email.lowercased() == normalizedEmail }
        guard !hasDuplicate else {
            throw CustomerStoreError.duplicateEmail
        }

        customers.append(Customer(name: trimmedName, email: trimmedEmail))
    }
}
