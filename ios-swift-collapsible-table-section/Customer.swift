//
//  Customer.swift
//  ios-swift-collapsible-table-section
//

import Foundation

struct Customer {
    let name: String
    let email: String
}

enum CustomerStoreError: Error {
    case emptyFields
    case invalidEmail
    case duplicateEmail
}

final class CustomerStore {
    static let shared = CustomerStore()

    private(set) var customers: [Customer] = []

    private init() {}

    func add(name: String, email: String) -> Result<Customer, CustomerStoreError> {
        let trimmedName = name.trimmingCharacters(in: .whitespacesAndNewlines)
        let trimmedEmail = email.trimmingCharacters(in: .whitespacesAndNewlines)

        guard !trimmedName.isEmpty, !trimmedEmail.isEmpty else {
            return .failure(.emptyFields)
        }

        guard isValidEmail(trimmedEmail) else {
            return .failure(.invalidEmail)
        }

        let normalizedEmail = trimmedEmail.lowercased()
        let isDuplicate = customers.contains { $0.email.lowercased() == normalizedEmail }
        guard !isDuplicate else {
            return .failure(.duplicateEmail)
        }

        let customer = Customer(name: trimmedName, email: trimmedEmail)
        customers.append(customer)
        return .success(customer)
    }

    private func isValidEmail(_ email: String) -> Bool {
        let parts = email.split(separator: "@", omittingEmptySubsequences: false)
        guard parts.count == 2 else { return false }

        let localPart = String(parts[0])
        let domainPart = String(parts[1])

        guard !localPart.isEmpty, !domainPart.isEmpty else { return false }
        guard domainPart.contains(".") else { return false }

        let domainComponents = domainPart.split(separator: ".", omittingEmptySubsequences: false)
        guard domainComponents.count >= 2 else { return false }
        guard domainComponents.allSatisfy({ !$0.isEmpty }) else { return false }

        return true
    }
}
