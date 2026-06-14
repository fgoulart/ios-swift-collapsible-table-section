//
//  AddCustomerViewController.swift
//  ios-swift-collapsible-table-section
//

import UIKit

protocol AddCustomerViewControllerDelegate: AnyObject {
    func addCustomerViewControllerDidAddCustomer(_ controller: AddCustomerViewController)
}

class AddCustomerViewController: UIViewController {

    weak var delegate: AddCustomerViewControllerDelegate?

    private let store: CustomerStore
    private let nameField = UITextField()
    private let emailField = UITextField()

    init(store: CustomerStore) {
        self.store = store
        super.init(nibName: nil, bundle: nil)
    }

    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    override func viewDidLoad() {
        super.viewDidLoad()

        title = "Add Customer"
        view.backgroundColor = .white
        navigationItem.rightBarButtonItem = UIBarButtonItem(
            title: "Save",
            style: .done,
            target: self,
            action: #selector(saveTapped)
        )

        configureTextField(nameField, placeholder: "Name")
        configureTextField(emailField, placeholder: "Email")
        emailField.keyboardType = .emailAddress
        emailField.autocapitalizationType = .none

        let stack = UIStackView(arrangedSubviews: [nameField, emailField])
        stack.axis = .vertical
        stack.spacing = 16
        stack.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(stack)

        NSLayoutConstraint.activate([
            stack.leadingAnchor.constraint(equalTo: view.layoutMarginsGuide.leadingAnchor),
            stack.trailingAnchor.constraint(equalTo: view.layoutMarginsGuide.trailingAnchor),
            stack.topAnchor.constraint(equalTo: topLayoutGuide.bottomAnchor, constant: 24)
        ])
    }

    private func configureTextField(_ textField: UITextField, placeholder: String) {
        textField.placeholder = placeholder
        textField.borderStyle = .roundedRect
        textField.translatesAutoresizingMaskIntoConstraints = false
        textField.heightAnchor.constraint(equalToConstant: 44).isActive = true
    }

    @objc private func saveTapped() {
        do {
            try store.addCustomer(name: nameField.text ?? "", email: emailField.text ?? "")
            delegate?.addCustomerViewControllerDidAddCustomer(self)
            navigationController?.popViewController(animated: true)
        } catch CustomerStoreError.emptyName {
            showAlert(message: "Name is required.")
        } catch CustomerStoreError.invalidEmail {
            showAlert(message: "Please enter a valid email address.")
        } catch CustomerStoreError.duplicateEmail {
            showAlert(message: "A customer with this email already exists.")
        } catch {
            showAlert(message: "Unable to save customer.")
        }
    }

    private func showAlert(message: String) {
        let alert = UIAlertController(title: "Error", message: message, preferredStyle: .alert)
        alert.addAction(UIAlertAction(title: "OK", style: .default))
        present(alert, animated: true)
    }
}
