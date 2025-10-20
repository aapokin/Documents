//
//  SettungsViewController.swift
//  Documents
//
//  Created by Artem Apokin on 20.10.2025.
//

import UIKit

final class SettingsViewController: UITableViewController {
    private enum Row: Int, CaseIterable {
        case sort
        case changePassword
    }

    override func viewDidLoad() {
        super.viewDidLoad()
        title = "Настройки"
        tableView.register(UITableViewCell.self, forCellReuseIdentifier: "cell")
        navigationItem.largeTitleDisplayMode = .always
    }

    override func numberOfSections(in tableView: UITableView) -> Int { 1 }

    override func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        Row.allCases.count
    }

    override func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {

        let row = Row(rawValue: indexPath.row)!
        let cell = tableView.dequeueReusableCell(withIdentifier: "cell", for: indexPath)
        cell.accessoryView = nil
        cell.accessoryType = .disclosureIndicator
        switch row {
        case .sort:
            cell.textLabel?.text = "Сортировка (A → Z)"
            let switchView = UISwitch()
            switchView.isOn = Settings.shared.sortAscending
            switchView.addTarget(self, action: #selector(sortSwitchChanged(_:)), for: .valueChanged)
            cell.accessoryView = switchView
            cell.accessoryType = .none
        case .changePassword:
            cell.textLabel?.text = "Поменять пароль"
            cell.accessoryType = .disclosureIndicator
        }
        return cell
    }

    @objc private func sortSwitchChanged(_ sender: UISwitch) {
        Settings.shared.sortAscending = sender.isOn
    }

    override func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        let row = Row(rawValue: indexPath.row)!
        tableView.deselectRow(at: indexPath, animated: true)
        switch row {
        case .sort:
            break
        case .changePassword:
       //     break
            let changeVC = PinViewController(mode: .change)
            changeVC.modalPresentationStyle = .fullScreen // или .pageSheet, .formSheet и т.д. по необходимости
            present(changeVC, animated: true)
//            let nav = UINavigationController(rootViewController: changeVC)
//            nav.modalPresentationStyle = .formSheet
//            present(nav, animated: true, completion: nil)
        }
    }
}
