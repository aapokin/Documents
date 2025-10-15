//
//  ImagesModel.swift
//  Documents
//
//  Created by Artem Apokin on 14.10.2025.
//

import Foundation
import UIKit

final class ImagesModel {
    
    var path: String
    
    var title: String {
        return NSString(
            string: path
        ).lastPathComponent
    }
    
    var images: [String] {
        let directoryContents = try? FileManager.default.contentsOfDirectory(atPath: path)
        return directoryContents ?? []
    }
    
    init(path: String) {
        self.path = path
        print(path)
    }
    
    func image(at index: Int) -> UIImage? {
        guard index >= 0 && index < images.count else { return nil }
        let imagePath = (path as NSString).appendingPathComponent(images[index])
        return UIImage(contentsOfFile: imagePath)
    }
    
    func addImage(_ image: UIImage) {
        guard let data = image.jpegData(compressionQuality: 1) else { return }
        
        // Генерируем уникальное имя файла
        let filename = UUID().uuidString + ".jpg"
        
        // Формируем полный путь к файлу
        let fileURL = URL(fileURLWithPath: path).appendingPathComponent(filename)
        
        do {
            try data.write(to: fileURL)
        } catch {
            print("Ошибка сохранения файла:", error.localizedDescription)
        }

    }
    
    func removeImage(at index: Int) {
        guard index >= 0 && index < images.count else { return }

        let fileURL = URL(fileURLWithPath: path).appendingPathComponent(images[index])
        do {
            try FileManager.default.removeItem(at: fileURL)
        } catch {
            print("Ошибка удаления файла:", error.localizedDescription)
        }
    }
    
}
