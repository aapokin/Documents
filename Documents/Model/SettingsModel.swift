//
//  SettingsModel.swift
//  Documents
//
//  Created by Artem Apokin on 20.10.2025.
//

import Foundation

final class Settings {
    static let shared = Settings()
    private let sortKey = "sortAscending"

    var sortAscending: Bool {
        get { UserDefaults.standard.object(forKey: sortKey) as? Bool ?? true }
        set {
            UserDefaults.standard.set(newValue, forKey: sortKey)
            NotificationCenter.default.post(name: .settingsChanged, object: nil)
        }
    }

    private init() {}
}

extension Notification.Name {
    static let settingsChanged = Notification.Name("SettingsChangedNotification")
}
