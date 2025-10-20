//
//  ImagesViewController.swift
//  Documents
//
//  Created by Artem Apokin on 14.10.2025.
//


import UIKit


import UIKit

class ImagesViewController: UIViewController {
    
    var model = ImagesModel(path: NSSearchPathForDirectoriesInDomains(.documentDirectory, .userDomainMask, true)[0])
    
    private let tableView = UITableView()
//    private var documentsPath: String!
//    private var imagesArray: [String]! // Массив имен файлов изображений
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        // Настраиваем таблицу

        tableView.delegate = self
        tableView.dataSource = self
        tableView.register(UITableViewCell.self, forCellReuseIdentifier: "cell")
        setupUI()
        tableView.reloadData()
      
        
//        loadImagesFromDocuments()
    }
    
    func setupUI() {
        title = model.title
        tableView.backgroundColor = .systemBackground
        view.addSubview(tableView)
        
        // Настраиваем навигационный бар
        navigationItem.title = title
        navigationItem.rightBarButtonItem = UIBarButtonItem(barButtonSystemItem: .add,
                                                           target: self,
                                                           action: #selector(addImage))
        
        tableView.translatesAutoresizingMaskIntoConstraints = false
        NSLayoutConstraint.activate([
            tableView.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor),
            tableView.leadingAnchor.constraint(equalTo: view.safeAreaLayoutGuide.leadingAnchor),
            tableView.trailingAnchor.constraint(equalTo: view.safeAreaLayoutGuide.trailingAnchor),
            tableView.bottomAnchor.constraint(equalTo: view.safeAreaLayoutGuide.bottomAnchor)
            ])
        
    }
    
    
    @objc func addImage() {
        let imagePicker = UIImagePickerController()
        imagePicker.sourceType = .photoLibrary
        imagePicker.delegate = self
        present(imagePicker, animated: true)
    }
    
//    private func saveImageToDocuments(_ image: UIImage) {
//        guard let data = image.jpegData(compressionQuality: 1) else { return }
//        
//        // Генерируем уникальное имя файла
//        let filename = UUID().uuidString + ".jpg"
//        
//        // Формируем полный путь к файлу
//        let fileURL = URL(fileURLWithPath: documentsPath).appendingPathComponent(filename)
//        
//        do {
//            try data.write(to: fileURL)
//            
//            // Обновляем массив изображений и таблицу
//            imagesArray.append(filename)
//            tableView.reloadData()
//        } catch {
//            print("Ошибка сохранения файла:", error.localizedDescription)
//        }
//    }
//    
//    private func deleteFile(at indexPath: IndexPath) {
//        let filename = imagesArray[indexPath.row]
//        let fileURL = URL(fileURLWithPath: documentsPath).appendingPathComponent(filename)
//        
//        do {
//            try FileManager.default.removeItem(at: fileURL)
//            imagesArray.remove(at: indexPath.row)
//            tableView.deleteRows(at: [indexPath], with: .automatic)
//        } catch {
//            print("Ошибка удаления файла:", error.localizedDescription)
//        }
//    }
    
//    private func loadImagesFromDocuments() {
//        let directoryContents = try? FileManager.default.contentsOfDirectory(atPath: documentsPath)
//        imagesArray = directoryContents ?? []
//        tableView.reloadData()
//    }
    
//    private func loadThumbnail(forFilename filename: String) -> UIImage? {
//        let fileURL = URL(fileURLWithPath: documentsPath).appendingPathComponent(filename)
//        return UIImage(contentsOfFile: fileURL.path)
//    }
}

// MARK: - TableView Data Source & Delegate

extension ImagesViewController: UITableViewDelegate, UITableViewDataSource {
    func numberOfSections(in tableView: UITableView) -> Int {
        return 1
    }
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return model.images.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        
        let cell = UITableViewCell()
        var config = UIListContentConfiguration.cell()
        config.text = model.images[indexPath.row]
        if let thumbnail =  model.image(at: indexPath.row) {
            config.image = thumbnail
        }
        cell.contentConfiguration = config
        
        return cell
    }
    
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return 80 // Устанавливаем высоту строки, чтобы было удобно видеть миниатюры
    }
    
    func tableView(_ tableView: UITableView, commit editingStyle: UITableViewCell.EditingStyle, forRowAt indexPath: IndexPath) {
        if editingStyle == .delete {
            model.removeImage(at: indexPath.row)
            tableView.reloadData()
        }
    }
}

// MARK: - Image Picker Controller Delegate

extension ImagesViewController: UIImagePickerControllerDelegate, UINavigationControllerDelegate {
    func imagePickerController(_ picker: UIImagePickerController, didFinishPickingMediaWithInfo info: [UIImagePickerController.InfoKey : Any]) {
        defer { dismiss(animated: true) }
        
        guard let selectedImage = info[.originalImage] as? UIImage else { return }
        model.addImage(selectedImage)
        tableView.reloadData()
    }
    
    func imagePickerControllerDidCancel(_ picker: UIImagePickerController) {
        dismiss(animated: true)
    }
}
