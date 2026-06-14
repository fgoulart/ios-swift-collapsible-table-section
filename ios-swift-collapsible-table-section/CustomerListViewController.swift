//
//  CustomerListViewController.swift
//  ios-swift-collapsible-table-section
//

import UIKit

//
// MARK: - View Controller
//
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
        
        self.title = CustomerStrings.listTitle
        navigationItem.rightBarButtonItem = UIBarButtonItem(
            barButtonSystemItem: .add,
            target: self,
            action: #selector(addCustomerTapped)
        )
        
        // Auto resizing the height of the cell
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
        emptyStateLabel.text = CustomerStrings.emptyState
        emptyStateLabel.textAlignment = .center
        emptyStateLabel.textColor = UIColor.lightGray
        emptyStateLabel.font = UIFont.systemFont(ofSize: 16)
        emptyStateLabel.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(emptyStateLabel)
        emptyStateLabel.centerXAnchor.constraint(equalTo: view.centerXAnchor).isActive = true
        emptyStateLabel.centerYAnchor.constraint(equalTo: view.centerYAnchor).isActive = true
    }
    
    private func updateEmptyState() {
        emptyStateLabel.isHidden = !store.customers.isEmpty
    }
    
    @objc func addCustomerTapped() {
        let addController = AddCustomerViewController(store: store)
        addController.delegate = self
        navigationController?.pushViewController(addController, animated: true)
    }
    
}

//
// MARK: - View Controller DataSource and Delegate
//
extension CustomerListViewController {

    override func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return store.customers.count
    }
    
    // Cell
    override func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell: CustomerTableViewCell = tableView.dequeueReusableCell(withIdentifier: "customerCell") as? CustomerTableViewCell ??
            CustomerTableViewCell(style: .default, reuseIdentifier: "customerCell")
        
        let customer = store.customers[indexPath.row]
        cell.configure(name: customer.name, email: customer.email)
        
        return cell
    }
    
    override func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return UITableView.automaticDimension
    }

}

//
// MARK: - Add Customer Delegate
//
extension CustomerListViewController: AddCustomerViewControllerDelegate {
    
    func addCustomerViewControllerDidAddCustomer(_: AddCustomerViewController) {
        tableView.reloadData()
        updateEmptyState()
    }
    
}
