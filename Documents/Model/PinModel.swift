//
//  PinModel.swift
//  Documents
//
//  Created by Artem Apokin on 16.10.2025.
//

enum PinError: Error {
    case incorrect
    case mismatch
    case needRepeat
}



import Foundation

final class PinModel {
    
    private var deletePinCounter = 0
    private var mismatchCounter = 0
    
    enum State {
        case noPasswordInitial
        case creatingRepeat
        case hasPassword

    }
    
    private var savedPin: String?
    private var enteredPin: String = ""
    private var repeatPin: String = ""
    
    private(set) var currentState: State = .noPasswordInitial
    
   
    init() {
        loadPin()
    }
    
    func update(_ digit: String,  completion: ((String) -> Void)?) {
        enteredPin.append(digit)
        completion?(enteredPin)
        
    }
    
    func deletePin() {
        print("Пин код обнулён")
        enteredPin = ""
        savePin()
        currentState = .noPasswordInitial
    }
    
    func deleteLast(completion: ((String) -> Void)?) {
        deletePinCounter += 1
        print(deletePinCounter)
        if deletePinCounter >= AppConstants.tapsToDeletePin {
            deletePinCounter = 0
            deletePin()
        }
        
        guard !enteredPin.isEmpty else { return }
        enteredPin.removeLast()
        completion?(enteredPin)
    }
    
    func didDone(pin: String, completion: ((Result<Bool, PinError>) -> Void)?) {
        if isValidNumber(pin) {
            enteredPin = ""
            switch currentState {
            case .noPasswordInitial:
                currentState = .creatingRepeat
                repeatPin = pin
                completion?(.failure(.needRepeat))
            case .hasPassword:
                guard let savedPin = savedPin else { return }
                if pin == savedPin {
                    completion?(.success(true))
                } else {
                    completion?(.failure(.mismatch))
                }
                
            case .creatingRepeat:
                if pin == repeatPin {
                    savePin()
                    currentState = .hasPassword
                    completion?(.success(true))
                } else {
                    mismatchCounter += 1
                    if mismatchCounter >= AppConstants.mismatnedPinCount {
                        repeatPin = ""
                        currentState = .noPasswordInitial
                    }
                    completion?(.failure(.mismatch))
                }
            }
    
        } else {
            enteredPin = ""
            completion?(.failure(.incorrect))
        }
    }
    
    func savePin() {
        KeychainService.shared.savePin(pin: enteredPin)
        currentState = .hasPassword
    }
    
    func loadPin() {
        guard let savedPin = KeychainService.shared.loadPin() else {
            currentState = .noPasswordInitial
            return
        }
        
        if savedPin.isEmpty {
            currentState = .noPasswordInitial
            self.savedPin = savedPin
        } else {
            currentState = .hasPassword
            self.savedPin = savedPin
        }
    }
    
    private func isValidNumber(_ inputString: String) -> Bool {
            // Проверяем длину строки
        guard inputString.count == AppConstants.pinLength else { return false }
            
            // Пробуем преобразовать строку в Int
            if let _ = Int(inputString) {
                return true
            } else {
                return false
            }
        }
    
}
