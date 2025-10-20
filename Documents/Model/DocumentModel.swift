//
//  DocumentModel.swift
//  Documents
//
//  Created by Artem Apokin on 09.10.2025.
//


import Foundation

final class DocumentModel: Codable {
    var path: String
    
    var title: String {
        return NSString(
            string: path
        ).lastPathComponent
    }
    
    var items: [String] {
        return (try? FileManager.default.contentsOfDirectory(atPath: path)) ?? []
    }
    
    init(path: String) {
        self.path = path
        print(path)
        
    }
    
    func sortedItems(ascending: Bool) -> [String] {
        let sorted = items.sorted()
        return ascending ? sorted : sorted.reversed()
    }
    
    func addItem(with title: String, content: String)
    {
        let url = URL(filePath: path + "/" + title + ".txt")
        try? content.data(using: .utf8)?.write(to: url)
    }
    
    func addFolder(with title: String)
    {
        let url = URL(filePath: path + "/" + title)
        try? FileManager.default.createDirectory(at: url, withIntermediateDirectories: true, attributes: nil)
    }
    
    func removeItem(at index: Int)
    {
        let item = items[index]
        let url = URL(filePath: path + "/" + item)
        try? FileManager.default.removeItem(at: url)
    }
    
    func isPathFolder(index: Int) -> Bool {
        var objcBool: ObjCBool = false
        FileManager.default.fileExists(atPath: path + "/" + items[index], isDirectory: &objcBool)
        return objcBool.boolValue
    }
    
    func isPathFolder(named itemName: String) -> Bool {
        var isDir: ObjCBool = false
        let fullPath = path + "/" + itemName
        FileManager.default.fileExists(atPath: fullPath, isDirectory: &isDir)
        return isDir.boolValue
    }
}
