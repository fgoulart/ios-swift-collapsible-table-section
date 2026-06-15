//
//  AddCustomerViewController.swift
//  ios-swift-collapsible-table-section
//

import UIKit

class AddCustomerViewController: UIViewController {

    var onCustomerAdded: (() -> Void)?

    private let nameField = UITextField()
    private let emailField = UITextField()
    private let saveButton = UIButton(type: .system)

    override func viewDidLoad() {
        super.viewDidLoad()

        title = "Add Customer"
        view.backgroundColor = .white

        navigationItem.leftBarButtonItem = UIBarButtonItem(
            barButtonSystemItem: .cancel,
            target: self,
            action: #selector(cancelTapped)
        )

        configureFields()
        configureSaveButton()
        layoutViews()
    }

    private func configureFields() {
        nameField.placeholder = "Name"
        nameField.borderStyle = .roundedRect
        nameField.autocapitalizationType = .words
        nameField.autocorrectionType = .no

        emailField.placeholder = "Email"
        emailField.borderStyle = .roundedRect
        emailField.keyboardType = .emailAddress
        emailField.autocapitalizationType = .none
        emailField.autocorrectionType = .no
    }

    private func configureSaveButton() {
        saveButton.setTitle("Save", for: .normal)
        saveButton.titleLabel?.font = UIFont.boldSystemFont(ofSize: 17)
        saveButton.addTarget(self, action: #selector(saveTapped), for: .touchUpInside)
    }

    private func layoutViews() {
        let stack = UIStackView(arrangedSubviews: [nameField, emailField, saveButton])
        stack.axis = .vertical
        stack.spacing = 16
        stack.translatesAutoresizingMaskIntoConstraints = false

        view.addSubview(stack)

        NSLayoutConstraint.activate([
            stack.leadingAnchor.constraint(equalTo: view.layoutMarginsGuide.leadingAnchor),
            stack.trailingAnchor.constraint(equalTo: view.layoutMarginsGuide.trailingAnchor),
            stack.topAnchor.constraint(equalTo: view.layoutMarginsGuide.topAnchor, constant: 24)
        ])
    }

    @objc private func cancelTapped() {
        navigationController?.popViewController(animated: true)
    }

    @objc private func saveTapped() {
        let result = CustomerStore.shared.add(name: nameField.text ?? "", email: emailField.text ?? "")

        switch result {
        case .success:
            onCustomerAdded?()
            navigationController?.popViewController(animated: true)
        case .failure(let error):
            showError(for: error)
        }
    }

    private func showError(for error: CustomerStoreError) {
        let message: String
        switch error {
        case .emptyFields:
            message = "Name and email are required."
        case .invalidEmail:
            message = "Please enter a valid email address."
        case .duplicateEmail:
            message = "A customer with this email already exists."
        }

        let alert = UIAlertController(title: "Unable to Save", message: message, preferredStyle: .alert)
        alert.addAction(UIAlertAction(title: "OK", style: .default))
        present(alert, animated: true)
    }
}
