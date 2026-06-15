//
//  CustomerListViewController.swift
//  ios-swift-collapsible-table-section
//

import UIKit

class CustomerListViewController: UITableViewController {

    private let store = CustomerStore.shared
    private let cellReuseIdentifier = "customerCell"

    override func viewDidLoad() {
        super.viewDidLoad()

        title = "Customers"
        tableView.estimatedRowHeight = 44.0
        tableView.rowHeight = UITableView.automaticDimension

        navigationItem.rightBarButtonItem = UIBarButtonItem(
            barButtonSystemItem: .add,
            target: self,
            action: #selector(addCustomerTapped)
        )
    }

    @objc private func addCustomerTapped() {
        let addController = AddCustomerViewController()
        addController.onCustomerAdded = { [weak self] in
            self?.tableView.reloadData()
        }
        navigationController?.pushViewController(addController, animated: true)
    }

    override func numberOfSections(in tableView: UITableView) -> Int {
        return 1
    }

    override func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return store.customers.count
    }

    override func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell: CollapsibleTableViewCell = tableView.dequeueReusableCell(withIdentifier: cellReuseIdentifier) as? CollapsibleTableViewCell ??
            CollapsibleTableViewCell(style: .default, reuseIdentifier: cellReuseIdentifier)

        let customer = store.customers[indexPath.row]
        cell.nameLabel.text = customer.name
        cell.detailLabel.text = customer.email

        return cell
    }

    override func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return UITableView.automaticDimension
    }
}
