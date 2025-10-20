//
//  PinViewController.swift
//  Documents
//
//  Created by Artem Apokin on 16.10.2025.
//

import UIKit
//import KeychainSwift

class PinViewController: UIViewController {
    
    enum Mode {
        case login
        case change
    }
    
    private let mode: Mode
    let model = PinModel()
    
    private lazy var pinPadView: PinPadView = {
        let pad = PinPadView()
        pad.onButtonTapped = handleButtonTap(_:)
        return pad
    }()
    
    init(mode: Mode) {
        self.mode = mode
        super.init(nibName: nil, bundle: nil)
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) не реализован")
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        view.backgroundColor = .systemBackground
        
        setupUI()
        setupConstraints()
        
        switch mode {
        case .login:
            model.loadPin()
        case .change:
            model.deletePin()
        }
        
        updateUIForState()
        
        
    }
    
    private func setupUI() {
        
        view.addSubview(pinPadView)
        
    }
    
    private func updateUIForState() {
        switch model.currentState {
        case .noPasswordInitial:
            pinPadView.infoLabel.text = "Создание пин-кода"
            pinPadView.pinTextField.placeholder = "Введите новый пин-код"
            pinPadView.pinTextField.text = nil
        case .creatingRepeat:
            pinPadView.pinTextField.placeholder = "Повторите пин-код"
            pinPadView.pinTextField.text = nil
        case .hasPassword:
            pinPadView.infoLabel.text = "Авторизация"
            pinPadView.pinTextField.placeholder = "Введите пин-код"
            pinPadView.pinTextField.text = nil
        }
    }
    
    private func setupConstraints() {
        pinPadView.translatesAutoresizingMaskIntoConstraints = false
        let safeAreaGuide = view.safeAreaLayoutGuide
        let height = UIScreen.main.bounds.width * 0.5
        
        NSLayoutConstraint.activate([
            pinPadView.heightAnchor.constraint(equalTo: safeAreaGuide.heightAnchor, constant: -height),
            pinPadView.leadingAnchor.constraint(equalTo: safeAreaGuide.leadingAnchor),
            pinPadView.trailingAnchor.constraint(equalTo: safeAreaGuide.trailingAnchor),
            pinPadView.bottomAnchor.constraint(equalTo: safeAreaGuide.bottomAnchor)
            
        ])
    }
    
    
    @objc private func handleButtonTap(_ value: String) {
        if value == "<" {
            if pinPadView.pinTextField.text?.isEmpty ?? true {
                updateUIForState()
            }
            model.deleteLast() { [weak self] pin in
                
                DispatchQueue.main.async {
                    self?.pinPadView.pinTextField.text = pin
                }
                
            }
            //pinPadView.pinTextField.deleteBackward()
        } else if value == "OK" {
            print("Нажали OK!")
            doneTapped()
        } else {
            
            model.update(value) { [weak self] pin in
                
                DispatchQueue.main.async {
                    self?.pinPadView.pinTextField.text = pin
                }
                
            }
        }
    }
    
    private func doneTapped() {
        guard let pin = pinPadView.pinTextField.text else {
            return
        }
        model.didDone(pin: pin) { [weak self] result in
            
            switch result {
            case .success(let pin):
                print("Пин-код успешно введён: \(pin)")
               // self?.updateUIForState()
                
                switch self?.mode {
                case .login:
                    DispatchQueue.main.async {
                        self?.presentMainTabBar()
                    }
                case .change:
                    self?.dismiss(animated: true)
                case .none:
                    break
                }
                
            case .failure(let error):
                
                switch error {
                case .incorrect:
                    print("Ошибка: введен некорректный PIN")
                    //self?.model.loadPin()
                case .mismatch:
                    print("Ошибка: значения не совпадают")
                case .needRepeat:
                    print("Ошибка: требуется повторить ввод")
                }
                self?.updateUIForState()
                print("Ошибка: \(error)")
            }
        }
    }

    
    private func presentMainTabBar() {
        let tabVC = MainTabBarController()
        tabVC.modalPresentationStyle = .fullScreen
        navigationController?.present(tabVC, animated: true)
    }
    
    
    private func showAlert(title: String, message: String) {
        let a = UIAlertController(title: title, message: message, preferredStyle: .alert)
        a.addAction(UIAlertAction(title: "ОК", style: .default, handler: nil))
        present(a, animated: true)
    }
    
}
