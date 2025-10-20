//
//  MainTabBarController.swift
//  Documents
//
//  Created by Artem Apokin on 20.10.2025.
//

import UIKit

final class MainTabBarController: UITabBarController {
    override func viewDidLoad() {
        super.viewDidLoad()
        let documents = DocumentsViewController()
        documents.tabBarItem = UITabBarItem(title: "Документы", image: UIImage(systemName: "folder"), tag: 0)

        let settings = SettingsViewController()
        settings.tabBarItem = UITabBarItem(title: "Настройки", image: UIImage(systemName: "gear"), tag: 1)

        viewControllers = [UINavigationController(rootViewController: documents),
                           UINavigationController(rootViewController: settings)]
    }
}
