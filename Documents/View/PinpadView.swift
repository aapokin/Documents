//
//  PinpadView.swift
//  Documents
//
//  Created by Artem Apokin on 16.10.2025.
//

import UIKit


final class PinPadView: UIView {
    
    public var onButtonTapped: ((String) -> Void)?
    
    lazy var infoLabel: UILabel = {
        let label = UILabel()
        label.translatesAutoresizingMaskIntoConstraints = false
        label.textAlignment = .center
        label.numberOfLines = 0
        let font = UIFont.systemFont(ofSize: 30)
        label.font = font
        label.text = "Авторизация"
        return label
    }()
    
    lazy var pinTextField: UITextField = {
        let textField = UITextField()
        textField.translatesAutoresizingMaskIntoConstraints = false
        textField.borderStyle = .roundedRect
        textField.textAlignment = .center
       // textField.isEditable = false
        textField.isSecureTextEntry = true
        textField.placeholder = "Введите пин-код..."
        
        
        textField.keyboardType = .numberPad
        textField.autocorrectionType = .no
        textField.textContentType = .oneTimeCode
        textField.returnKeyType = .done
        textField.clearsOnBeginEditing = true
        textField.layer.cornerRadius = 8
        textField.clipsToBounds = true
        textField.font = UIFont.systemFont(ofSize: 25)
        textField.backgroundColor = UIColor.lightGray.withAlphaComponent(0.2)
        textField.contentHorizontalAlignment = .center
        textField.minimumFontSize = 17
        textField.adjustsFontSizeToFitWidth = true
        textField.text = "" // Очистка поля перед началом ввода
        
        
        return textField
    }()
    
    private let pinpadView: UIView = {
        let view = UIView()
        view.translatesAutoresizingMaskIntoConstraints = false
        
        return view
    }()
    
    
    private let pinPadStackView: UIStackView = {
        let stackView = UIStackView()
        stackView.translatesAutoresizingMaskIntoConstraints = false
        stackView.axis = .vertical
        stackView.distribution = .fillEqually
        stackView.spacing = AppConstants.pinPadSpacing
        return stackView
    }()
    
    private let button1 = PinButton(title: "1")
    private let button2 = PinButton(title: "2")
    private let button3 = PinButton(title: "3")
    private let button4 = PinButton(title: "4")
    private let button5 = PinButton(title: "5")
    private let button6 = PinButton(title: "6")
    private let button7 = PinButton(title: "7")
    private let button8 = PinButton(title: "8")
    private let button9 = PinButton(title: "9")
    private let button0 = PinButton(title: "0")
    private let buttonDone = PinButton(title: "OK")
    private let buttonDelete = PinButton(title: "<")
    
    init() {
        super.init(frame: .zero)
        
        setupViews()
        setupButtons()
        setConstraints()
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    private func setupViews() {
        
        self.backgroundColor = .systemBackground
        
        self.addSubview(infoLabel)
        self.addSubview(pinTextField)
        self.addSubview(pinpadView)
        pinpadView.addSubview(pinPadStackView)
        
        let horizontalStack1 = UIStackView(arrangedSubviews: [button1, button2, button3])
        horizontalStack1.axis = .horizontal
        horizontalStack1.distribution = .fillEqually
        horizontalStack1.spacing = AppConstants.pinPadSpacing
        pinPadStackView.addArrangedSubview(horizontalStack1)
        
        let horizontalStack2 = UIStackView(arrangedSubviews: [button4, button5, button6])
        horizontalStack2.axis = .horizontal
        horizontalStack2.distribution = .fillEqually
        horizontalStack2.spacing = AppConstants.pinPadSpacing
        pinPadStackView.addArrangedSubview(horizontalStack2)
        
        let horizontalStack3 = UIStackView(arrangedSubviews: [button7, button8, button9])
        horizontalStack3.axis = .horizontal
        horizontalStack3.distribution = .fillEqually
        horizontalStack3.spacing = AppConstants.pinPadSpacing
        pinPadStackView.addArrangedSubview(horizontalStack3)
        
        let horizontalStack4 = UIStackView(arrangedSubviews: [buttonDelete, button0, buttonDone])
        horizontalStack4.axis = .horizontal
        horizontalStack4.distribution = .fillEqually
        horizontalStack4.spacing = AppConstants.pinPadSpacing
        pinPadStackView.addArrangedSubview(horizontalStack4)
        
    }
    
    private func setConstraints() {
        
        let spacing = AppConstants.pinPadSpacing
        let standartHeight: CGFloat = AppConstants.standartHeight
        
        NSLayoutConstraint.activate([
            
            infoLabel.topAnchor.constraint(equalTo: self.topAnchor, constant: spacing),
            infoLabel.leftAnchor.constraint(equalTo: self.leftAnchor, constant: spacing),
            infoLabel.rightAnchor.constraint(equalTo: self.rightAnchor, constant: -spacing),
            infoLabel.heightAnchor.constraint(equalToConstant: standartHeight),
            
            pinTextField.topAnchor.constraint(equalTo: infoLabel.bottomAnchor, constant: spacing),
            pinTextField.leftAnchor.constraint(equalTo: self.leftAnchor, constant: spacing),
            pinTextField.rightAnchor.constraint(equalTo: self.rightAnchor, constant: -spacing),
            pinTextField.heightAnchor.constraint(equalToConstant: standartHeight),
            
            pinpadView.topAnchor.constraint(equalTo: pinTextField.bottomAnchor, constant: spacing),
            pinpadView.leftAnchor.constraint(equalTo: self.leftAnchor, constant: spacing),
            pinpadView.rightAnchor.constraint(equalTo: self.rightAnchor, constant: -spacing),
            pinpadView.heightAnchor.constraint(equalTo: self.widthAnchor, constant: -spacing * 2),
            
            pinPadStackView.topAnchor.constraint(equalTo: pinpadView.topAnchor, constant: spacing),
            pinPadStackView.bottomAnchor.constraint(equalTo: pinpadView.bottomAnchor, constant: spacing),
            pinPadStackView.leftAnchor.constraint(equalTo: pinpadView.leftAnchor, constant: spacing),
            pinPadStackView.rightAnchor.constraint(equalTo: pinpadView.rightAnchor, constant: -spacing),
            
            
        ])
        
    }
    
    private func setupButtons() {
        addAction(for: button1, with: "1")
        addAction(for: button2, with: "2")
        addAction(for: button3, with: "3")
        addAction(for: button4, with: "4")
        addAction(for: button5, with: "5")
        addAction(for: button6, with: "6")
        addAction(for: button7, with: "7")
        addAction(for: button8, with: "8")
        addAction(for: button9, with: "9")
        addAction(for: button0, with: "0")
        addAction(for: buttonDone, with: "OK") // Можно обрабатывать отдельно
        addAction(for: buttonDelete, with: "<") // Для удаления символа
    }
    
    private func addAction(for button: UIButton, with title: String) {
        button.addTarget(self, action: #selector(buttonTapped(_:)), for: .touchUpInside)
    }
    
    @objc private func buttonTapped(_ sender: UIButton) {
        guard let title = sender.titleLabel?.text else { return }
        onButtonTapped?(title)
    }
    
    
}


