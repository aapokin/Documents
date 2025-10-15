//
//  ImageViewController.swift
//  Documents
//
//  Created by Artem Apokin on 14.10.2025.
//
import UIKit



class ImageViewController: UIViewController {
    
    private let tableView = UITableView()
    private var documentsPath: String!
    private var imagesArray: [String]! // Массив имен файлов изображений
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        // Настраиваем таблицу
        tableView.delegate = self
        tableView.dataSource = self
        tableView.register(UITableViewCell.self, forCellReuseIdentifier: "cell")
        view.addSubview(tableView)
        
        // Настраиваем навигационный бар
        navigationItem.title = "Документы"
        navigationItem.rightBarButtonItem = UIBarButtonItem(barButtonSystemItem: .add,
                                                           target: self,
                                                           action: #selector(addImage))
        
        // Проверяем существование пути к документам
        if let documentDirUrl = FileManager.default.urls(for: .documentDirectory, in: .userDomainMask).first {
            documentsPath = documentDirUrl.path
        }
        
        loadImagesFromDocuments()
    }
    
    override func viewWillLayoutSubviews() {
        super.viewWillLayoutSubviews()
        tableView.frame = view.bounds
    }
    
    @objc func addImage() {
        let imagePicker = UIImagePickerController()
        imagePicker.sourceType = .photoLibrary
        imagePicker.delegate = self
        present(imagePicker, animated: true)
    }
    
    private func saveImageToDocuments(_ image: UIImage) {
        guard let data = image.jpegData(compressionQuality: 1) else { return }
        
        // Генерируем уникальное имя файла
        let filename = UUID().uuidString + ".jpg"
        
        // Формируем полный путь к файлу
        let fileURL = URL(fileURLWithPath: documentsPath).appendingPathComponent(filename)
        
        do {
            try data.write(to: fileURL)
            
            // Обновляем массив изображений и таблицу
            imagesArray.append(filename)
            tableView.reloadData()
        } catch {
            print("Ошибка сохранения файла:", error.localizedDescription)
        }
    }
    
    private func deleteFile(at indexPath: IndexPath) {
        let filename = imagesArray[indexPath.row]
        let fileURL = URL(fileURLWithPath: documentsPath).appendingPathComponent(filename)
        
        do {
            try FileManager.default.removeItem(at: fileURL)
            imagesArray.remove(at: indexPath.row)
            tableView.deleteRows(at: [indexPath], with: .automatic)
        } catch {
            print("Ошибка удаления файла:", error.localizedDescription)
        }
    }
    
    private func loadImagesFromDocuments() {
        let directoryContents = try? FileManager.default.contentsOfDirectory(atPath: documentsPath)
        imagesArray = directoryContents ?? []
        tableView.reloadData()
    }
    
    private func loadThumbnail(forFilename filename: String) -> UIImage? {
        let fileURL = URL(fileURLWithPath: documentsPath).appendingPathComponent(filename)
        return UIImage(contentsOfFile: fileURL.path)
    }
}

// MARK: - TableView Data Source & Delegate

extension ImageViewController: UITableViewDelegate, UITableViewDataSource {
    func numberOfSections(in tableView: UITableView) -> Int {
        return 1
    }
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return imagesArray.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "cell", for: indexPath)
        
        // Подписываем изображение именем файла
        cell.textLabel?.text = imagesArray[indexPath.row]
        
        // Загружаем картинку и устанавливаем её в ячейку
        if let thumbnail = loadThumbnail(forFilename: imagesArray[indexPath.row]) {
            cell.imageView?.image = thumbnail
            cell.imageView?.contentMode = .scaleAspectFit
        }
        
        return cell
    }
    
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return 80 // Устанавливаем высоту строки, чтобы было удобно видеть миниатюры
    }
    
    func tableView(_ tableView: UITableView, commit editingStyle: UITableViewCell.EditingStyle, forRowAt indexPath: IndexPath) {
        if editingStyle == .delete {
            deleteFile(at: indexPath)
        }
    }
}

// MARK: - Image Picker Controller Delegate

extension ImageViewController: UIImagePickerControllerDelegate, UINavigationControllerDelegate {
    func imagePickerController(_ picker: UIImagePickerController, didFinishPickingMediaWithInfo info: [UIImagePickerController.InfoKey : Any]) {
        defer { dismiss(animated: true) }
        
        guard let selectedImage = info[.originalImage] as? UIImage else { return }
        saveImageToDocuments(selectedImage)
    }
    
    func imagePickerControllerDidCancel(_ picker: UIImagePickerController) {
        dismiss(animated: true)
    }
}
