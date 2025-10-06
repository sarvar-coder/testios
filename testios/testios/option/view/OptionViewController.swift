//
//  OptionViewController.swift
//  testios
//
//  Created by Sarvar Boltaboyev on 05/10/25.
//

import Foundation
import UIKit

class OptionViewController: UIViewController, UITableViewDataSource, UITableViewDelegate {

    // MARK: - Properties

    private let tableView = UITableView(frame: .zero, style: .insetGrouped)
    private let saveButton = UIButton(type: .system)

    private var sections: [SectionType] = [
        .switchOptions(title: "Qo'shimcha talablar", options: [
            Option(title: "Child Seat", value: "2000.00", isOn: false, icon: UIImage(systemName: "location.fill")),
            Option(title: "No Smoking", value: "200.00", isOn: false)
        ]),
        .checkboxOptions(title: "Istaklar", options: [
            Option(title: "Telefon qilmang", isChecked: false),
            Option(title: "Need assistance", isChecked: false),
            Option(title: "Have a pet", isChecked: false),
            Option(title: "Can't speak", isChecked: false)
        ])
    ]

    // MARK: - View Lifecycle

    override func viewDidLoad() {
        super.viewDidLoad()
        setupViews()
        view.backgroundColor = .white
    }

    private func setupViews() {
        view.addSubview(tableView)
        view.addSubview(saveButton)

        tableView.translatesAutoresizingMaskIntoConstraints = false
        saveButton.translatesAutoresizingMaskIntoConstraints = false
    

        tableView.dataSource = self
        tableView.delegate = self
        tableView.register(SwitchOptionCell.self, forCellReuseIdentifier: "SwitchOptionCell")
        tableView.register(CheckboxOptionCell.self, forCellReuseIdentifier: "CheckboxOptionCell")
        
        saveButton.setTitle("Saqlash", for: .normal)
        saveButton.backgroundColor = .blue
        saveButton.layer.cornerRadius = 15
        saveButton.setTitleColor(.white, for: .normal)
        saveButton.addTarget(self, action: #selector(saveButtonTapped), for: .touchUpInside)

        NSLayoutConstraint.activate([
            tableView.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor),
            tableView.leadingAnchor.constraint(equalTo: view.safeAreaLayoutGuide.leadingAnchor),
            tableView.trailingAnchor.constraint(equalTo: view.safeAreaLayoutGuide.trailingAnchor),
//            tableView.bottomAnchor.constraint(equalTo: view.safeAreaLayoutGuide.bottomAnchor),
            tableView.heightAnchor.constraint(equalToConstant: 500),
            
            saveButton.topAnchor.constraint(equalToSystemSpacingBelow: tableView.bottomAnchor, multiplier: 2),
            saveButton.leadingAnchor.constraint(equalToSystemSpacingAfter: view.leadingAnchor, multiplier: 1),
            view.trailingAnchor.constraint(equalToSystemSpacingAfter: saveButton.trailingAnchor, multiplier: 1),
            saveButton.heightAnchor.constraint(equalToConstant: 50)
        ])
    }
    
    // MARK: - UITableViewDataSource
    
    func numberOfSections(in tableView: UITableView) -> Int {
        return sections.count
    }

    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        switch sections[section] {
        case .switchOptions(_, let options):
            return options.count
        case .checkboxOptions(_, let options):
            return options.count
        }
    }

    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let section = sections[indexPath.section]
        
        switch section {
        case .switchOptions(_, let options):
            guard let cell = tableView.dequeueReusableCell(withIdentifier: "SwitchOptionCell", for: indexPath) as? SwitchOptionCell else {
                return UITableViewCell()
            }
            let option = options[indexPath.row]
            cell.configure(with: option)
            
            cell.switchControl.tag = (indexPath.section * 1000) + indexPath.row
            cell.switchControl.addTarget(self, action: #selector(switchToggled(_:)), for: .valueChanged)
            return cell
            
        case .checkboxOptions(_, let options):
            guard let cell = tableView.dequeueReusableCell(withIdentifier: "CheckboxOptionCell", for: indexPath) as? CheckboxOptionCell else {
                return UITableViewCell()
            }
            let option = options[indexPath.row]
            cell.configure(with: option)

            // Add a target for the checkbox button
            cell.checkboxButton.tag = (indexPath.section * 1000) + indexPath.row
            cell.checkboxButton.addTarget(self, action: #selector(checkboxTapped(_:)), for: .touchUpInside)
            return cell
        }
    }

    // MARK: - UITableViewDelegate

    func tableView(_ tableView: UITableView, titleForHeaderInSection section: Int) -> String? {
        switch sections[section] {
        case .switchOptions(let title, _):
            return title
        case .checkboxOptions(let title, _):
            return title
        }
    }
    
    // MARK: - Action Handlers
    @objc private func checkboxTapped(_ sender: UIButton) {
        let sectionIndex = sender.tag / 1000
        let rowIndex = sender.tag % 1000
        
        sender.isSelected.toggle()

        // Update the data model
        if case .checkboxOptions(let title, var options) = sections[sectionIndex] {
            options[rowIndex].isChecked = sender.isSelected
            sections[sectionIndex] = .checkboxOptions(title: title, options: options)
        }
    }
    
    @objc private func switchToggled(_ sender: UISwitch) {
        let sectionIndex = sender.tag / 1000
        let rowIndex = sender.tag % 1000

        if case .switchOptions(let title, var options) = sections[sectionIndex] {
            options[rowIndex].isOn = sender.isOn
            sections[sectionIndex] = .switchOptions(title: title, options: options)
        }
    }
    
    @objc func saveButtonTapped() {
        dismiss(animated: true)
    }
}
