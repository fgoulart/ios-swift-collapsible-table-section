//
//  CustomerListViewController.swift
//  ios-swift-collapsible-table-section
//

import UIKit

class CustomerListViewController: UITableViewController {

    private let store: CustomerStore
    private let emptyStateLabel = UILabel()

    init(store: CustomerStore) {
        self.store = store
        super.init(style: .plain)
    }

    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    override func viewDidLoad() {
        super.viewDidLoad()

        title = "Customers"
        navigationItem.rightBarButtonItem = UIBarButtonItem(
            barButtonSystemItem: .add,
            target: self,
            action: #selector(addCustomerTapped)
        )

        tableView.estimatedRowHeight = 44.0
        tableView.rowHeight = UITableView.automaticDimension
        tableView.tableFooterView = UIView()

        setupEmptyStateLabel()
        updateEmptyState()
    }

    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        tableView.reloadData()
        updateEmptyState()
    }

    private func setupEmptyStateLabel() {
        emptyStateLabel.text = "No customers yet"
        emptyStateLabel.textAlignment = .center
        emptyStateLabel.textColor = .lightGray
        emptyStateLabel.font = UIFont.systemFont(ofSize: 16)
        emptyStateLabel.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(emptyStateLabel)
        NSLayoutConstraint.activate([
            emptyStateLabel.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            emptyStateLabel.centerYAnchor.constraint(equalTo: view.centerYAnchor)
        ])
    }

    private func updateEmptyState() {
        emptyStateLabel.isHidden = !store.customers.isEmpty
    }

    @objc private func addCustomerTapped() {
        let addController = AddCustomerViewController(store: store)
        addController.delegate = self
        navigationController?.pushViewController(addController, animated: true)
    }

    override func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return store.customers.count
    }

    override func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell: CustomerTableViewCell = tableView.dequeueReusableCell(withIdentifier: "customerCell") as? CustomerTableViewCell
            ?? CustomerTableViewCell(style: .default, reuseIdentifier: "customerCell")

        let customer = store.customers[indexPath.row]
        cell.configure(name: customer.name, email: customer.email)
        return cell
    }
}

extension CustomerListViewController: AddCustomerViewControllerDelegate {
    func addCustomerViewControllerDidAddCustomer(_ controller: AddCustomerViewController) {
        tableView.reloadData()
        updateEmptyState()
    }
}
