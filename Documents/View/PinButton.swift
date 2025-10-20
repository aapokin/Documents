//
//  PinButton.swift
//  Documents
//
//  Created by Artem Apokin on 16.10.2025.
//

import UIKit

final class PinButton: UIButton {
    
    var actionHandler: (() -> Void)?
    
    init(title: String,
         titleColor: UIColor = .darkText,
         backgroundColor: UIColor = .systemBackground,
         titleSize: CGFloat = 16,
         onTap: (() -> Void)? = nil) {
        
        self.actionHandler = onTap
        
        super.init(frame: .zero)
        
        self.setTitle(title, for: .normal)
        self.setTitleColor(titleColor, for: .normal)
        self.backgroundColor = .systemBackground
        
        self.layer.cornerRadius = 10
        
        self.layer.shadowColor = UIColor.black.cgColor
        self.layer.shadowOpacity = 0.7
        self.layer.shadowOffset = CGSize(width: 4, height: 4)
        self.layer.shadowRadius = 4
        
        self.clipsToBounds = false
        self.titleLabel?.font = UIFont.boldSystemFont(ofSize: titleSize)
        
        addTarget(self, action: #selector(buttonTapped), for: .touchUpInside)
        
        self.translatesAutoresizingMaskIntoConstraints = false
        
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    @objc func buttonTapped() {
        actionHandler?()
    }
}
