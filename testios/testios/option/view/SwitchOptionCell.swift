//
//  SwitchOptionCell.swift
//  testios
//
//  Created by Sarvar Boltaboyev on 05/10/25.
//

import Foundation
import UIKit

class SwitchOptionCell: UITableViewCell {

    static let reuseIdentifier = "SwitchOptionCell"

    let iconImageView = UIImageView()
    let titleLabel = UILabel()
    let valueLabel = UILabel()
    let switchControl = UISwitch()

    override init(style: UITableViewCell.CellStyle, reuseIdentifier: String?) {
        super.init(style: style, reuseIdentifier: reuseIdentifier)
        setupViews()
    }

    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    private func setupViews() {
        // Configure and add subviews
        contentView.addSubview(iconImageView)
        contentView.addSubview(titleLabel)
        contentView.addSubview(valueLabel)
        contentView.addSubview(switchControl)

        iconImageView.translatesAutoresizingMaskIntoConstraints = false
        titleLabel.translatesAutoresizingMaskIntoConstraints = false
        valueLabel.translatesAutoresizingMaskIntoConstraints = false
        switchControl.translatesAutoresizingMaskIntoConstraints = false

        // Add constraints
        NSLayoutConstraint.activate([
            iconImageView.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 16),
            iconImageView.centerYAnchor.constraint(equalTo: contentView.centerYAnchor),
            iconImageView.widthAnchor.constraint(equalToConstant: 40),
            iconImageView.heightAnchor.constraint(equalToConstant: 40),

            titleLabel.leadingAnchor.constraint(equalTo: iconImageView.trailingAnchor, constant: 16),
            titleLabel.topAnchor.constraint(equalTo: contentView.topAnchor, constant: 8),
            
            valueLabel.topAnchor.constraint(equalToSystemSpacingBelow: titleLabel.bottomAnchor, multiplier: 1),

            valueLabel.leadingAnchor.constraint(equalTo: iconImageView.trailingAnchor, constant: 16),
            valueLabel.bottomAnchor.constraint(equalTo: contentView.bottomAnchor, constant: -8),

            switchControl.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -16),
            switchControl.centerYAnchor.constraint(equalTo: contentView.centerYAnchor)
        ])
    }

    func configure(with option: Option) {
        titleLabel.text = option.title
        valueLabel.text = option.value
        switchControl.isOn = option.isOn
        iconImageView.image = option.icon
    }
}
