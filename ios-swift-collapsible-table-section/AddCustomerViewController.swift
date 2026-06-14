//
//  AddCustomerViewController.swift
//  ios-swift-collapsible-table-section
//

import UIKit

protocol AddCustomerViewControllerDelegate: AnyObject {
    func addCustomerViewControllerDidAddCustomer(_ controller: AddCustomerViewController)
}

//
// MARK: - View Controller
//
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
        
        self.title = CustomerStrings.addTitle
        view.backgroundColor = UIColor.white
        navigationItem.rightBarButtonItem = UIBarButtonItem(
            title: CustomerStrings.save,
            style: .done,
            target: self,
            action: #selector(saveTapped)
        )
        
        let marginGuide = view.layoutMarginsGuide
        
        configureTextField(nameField, placeholder: CustomerStrings.namePlaceholder)
        configureTextField(emailField, placeholder: CustomerStrings.emailPlaceholder)
        emailField.keyboardType = .emailAddress
        emailField.autocapitalizationType = .none
        
        view.addSubview(nameField)
        nameField.translatesAutoresizingMaskIntoConstraints = false
        nameField.leadingAnchor.constraint(equalTo: marginGuide.leadingAnchor).isActive = true
        nameField.trailingAnchor.constraint(equalTo: marginGuide.trailingAnchor).isActive = true
        if #available(iOS 11.0, *) {
            nameField.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 24).isActive = true
        } else {
            nameField.topAnchor.constraint(equalTo: topLayoutGuide.bottomAnchor, constant: 24).isActive = true
        }
        nameField.heightAnchor.constraint(equalToConstant: 44).isActive = true
        
        view.addSubview(emailField)
        emailField.translatesAutoresizingMaskIntoConstraints = false
        emailField.leadingAnchor.constraint(equalTo: marginGuide.leadingAnchor).isActive = true
        emailField.trailingAnchor.constraint(equalTo: marginGuide.trailingAnchor).isActive = true
        emailField.topAnchor.constraint(equalTo: nameField.bottomAnchor, constant: 16).isActive = true
        emailField.heightAnchor.constraint(equalToConstant: 44).isActive = true
    }
    
    private func configureTextField(_ textField: UITextField, placeholder: String) {
        textField.placeholder = placeholder
        textField.borderStyle = .roundedRect
    }
    
    @objc func saveTapped() {
        do {
            try store.addCustomer(name: nameField.text ?? "", email: emailField.text ?? "")
            delegate?.addCustomerViewControllerDidAddCustomer(self)
            navigationController?.popViewController(animated: true)
        } catch CustomerStoreError.emptyName {
            showAlert(message: CustomerStrings.nameRequired)
        } catch CustomerStoreError.invalidEmail {
            showAlert(message: CustomerStrings.invalidEmail)
        } catch CustomerStoreError.duplicateEmail {
            showAlert(message: CustomerStrings.duplicateEmail)
        } catch {
            showAlert(message: CustomerStrings.saveFailed)
        }
    }
    
    private func showAlert(message: String) {
        let alert = UIAlertController(title: CustomerStrings.errorTitle, message: message, preferredStyle: .alert)
        alert.addAction(UIAlertAction(title: CustomerStrings.ok, style: .default))
        present(alert, animated: true)
    }
    
}
