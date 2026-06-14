//
//  CustomerTableViewCell.swift
//  ios-swift-collapsible-table-section
//

import UIKit

class CustomerTableViewCell: UITableViewCell {
    
    let nameLabel = UILabel()
    let emailLabel = UILabel()
    
    // MARK: Initalizers
    override init(style: UITableViewCell.CellStyle, reuseIdentifier: String?) {
        super.init(style: style, reuseIdentifier: reuseIdentifier)
        
        let marginGuide = contentView.layoutMarginsGuide
        
        // configure nameLabel
        contentView.addSubview(nameLabel)
        nameLabel.translatesAutoresizingMaskIntoConstraints = false
        nameLabel.leadingAnchor.constraint(equalTo: marginGuide.leadingAnchor).isActive = true
        nameLabel.topAnchor.constraint(equalTo: marginGuide.topAnchor).isActive = true
        nameLabel.trailingAnchor.constraint(equalTo: marginGuide.trailingAnchor).isActive = true
        nameLabel.numberOfLines = 0
        nameLabel.font = UIFont.systemFont(ofSize: 16)
        
        // configure emailLabel
        contentView.addSubview(emailLabel)
        emailLabel.lineBreakMode = .byWordWrapping
        emailLabel.translatesAutoresizingMaskIntoConstraints = false
        emailLabel.leadingAnchor.constraint(equalTo: marginGuide.leadingAnchor).isActive = true
        emailLabel.bottomAnchor.constraint(equalTo: marginGuide.bottomAnchor).isActive = true
        emailLabel.trailingAnchor.constraint(equalTo: marginGuide.trailingAnchor).isActive = true
        emailLabel.topAnchor.constraint(equalTo: nameLabel.bottomAnchor, constant: 5).isActive = true
        emailLabel.numberOfLines = 0
        emailLabel.font = UIFont.systemFont(ofSize: 12)
        emailLabel.textColor = UIColor.lightGray
    }
    
    required init?(coder aDecoder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    func configure(name: String, email: String) {
        nameLabel.text = name
        emailLabel.text = email
    }
    
}
