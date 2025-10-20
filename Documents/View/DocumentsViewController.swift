//
//  DocumentsViewController.swift
//  Documents
//
//  Created by Artem Apokin on 09.10.2025.
//

import UIKit

class DocumentsViewController: UIViewController, UIImagePickerControllerDelegate & UINavigationControllerDelegate {
    

    var model = DocumentModel(path: NSSearchPathForDirectoriesInDomains(.documentDirectory, .userDomainMask, true)[0])

    private var ascending: Bool {
            return Settings.shared.sortAscending
        }
    
    private var tableView = UITableView(frame: .zero, style: .plain)

    override func viewDidLoad() {
        super.viewDidLoad()
        
        title = model.title
        tableView.dataSource = self
        tableView.delegate = self
        
        
        
        let createFolderButton = UIBarButtonItem(image: UIImage(systemName: "folder.badge.plus"), style: .plain, target: self, action: #selector(didTapCreateFolder))
        let createItemButton = UIBarButtonItem(image: UIImage(systemName: "square.and.arrow.up"), style: .plain, target: self, action: #selector(didTapCreateItem))
        let pickImageButton = UIBarButtonItem(image: UIImage(systemName: "photo"), style: .plain, target: self, action: #selector(didTapAddImage))
        
        
        navigationItem.rightBarButtonItems = [createFolderButton, pickImageButton]
            
        
        view.addSubview(tableView)
        
        NotificationCenter.default.addObserver(self, selector: #selector(settingsChanged), name: .settingsChanged, object: nil)
        
        tableView.translatesAutoresizingMaskIntoConstraints = false
        NSLayoutConstraint.activate([
            tableView.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor),
            tableView.leadingAnchor.constraint(equalTo: view.safeAreaLayoutGuide.leadingAnchor),
            tableView.trailingAnchor.constraint(equalTo: view.safeAreaLayoutGuide.trailingAnchor),
            tableView.bottomAnchor.constraint(equalTo: view.safeAreaLayoutGuide.bottomAnchor)
            ])
        
    }
    
    @objc private func settingsChanged() {
           tableView.reloadData()
       }
    
    @objc private func didTapCreateFolder() {
        TextPicker.shared.showAddFolder(in: self) { [weak self] title in
            self?.model.addFolder(with: title)
            self?.tableView.reloadData()
        }
    }
    
    @objc private func didTapCreateItem() {
        TextPicker.shared.showCreateItem(in: self) { [weak self] title in
            self?.model.addItem(with: title, content: "")
            self?.tableView.reloadData()
        }
    }
    
    @objc private func didTapAddImage() {
        let imagePicker = UIImagePickerController()
                imagePicker.sourceType = .photoLibrary
                imagePicker.delegate = self
                present(imagePicker, animated: true)
    }


}

extension DocumentsViewController: UITableViewDataSource {
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        model.items.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let itemName = model.sortedItems(ascending: ascending)[indexPath.row]
        let cell = UITableViewCell(style: .default, reuseIdentifier: nil)
        cell.textLabel?.text = itemName
        
        // Проверяем, папка ли это, по имени
        if model.isPathFolder(named: itemName) {
            cell.accessoryType = .disclosureIndicator
        } else {
            cell.accessoryType = .none
        }
        return cell
    }
    
    

}

extension DocumentsViewController: UITableViewDelegate {
    
    func tableView(_ tableView: UITableView, canEditRowAt indexPath: IndexPath) -> Bool {
        return true
    }
    
    func tableView(_ tableView: UITableView, commit editingStyle: UITableViewCell.EditingStyle, forRowAt indexPath: IndexPath) {
        if editingStyle == .delete {
            model.removeItem(at: indexPath.row)
            tableView.deleteRows(at: [indexPath], with: .fade)
        }
    }
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        let itemName = model.sortedItems(ascending: ascending)[indexPath.row]
        
        if model.isPathFolder(named: itemName) {
            let vc = DocumentsViewController()
            vc.model.path = model.path + "/" + itemName
            navigationController?.pushViewController(vc, animated: true)
           
            
        } else {
            do {
                let string = try NSString(contentsOf: URL(filePath: model.path + "/" + model.items[indexPath.row]), encoding: NSUTF8StringEncoding)
                TextPicker.shared.showMessage(in: self, title: model.items[indexPath.row], with: string as String)
            } catch {
                print("Error: \(error)")
            }
           
          
        }
    }
    
}
