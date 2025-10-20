//
//  KeychainService.swift
//  Documents
//
//  Created by Artem Apokin on 16.10.2025.
//

import KeychainSwift
import Foundation

final class KeychainService {
    
    static let shared = KeychainService()
    private let keychain = KeychainSwift()
    
    private init() {}
    

    func savePin(pin: String) {
        keychain.set(pin, forKey: "pin")
    }
    
    func loadPin() -> String? {
        return keychain.get("pin")
    }
    
    func deletePin() {
        keychain.delete("pin")
    }
    
}
