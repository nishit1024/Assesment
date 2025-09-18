//
//  Filemanager.swift
//  Assessment
//
//  Created by Nishit Panchal on 18/09/25.
//
import Foundation

class Filemanager {
    private let fileManager = FileManager.default
    private var rootLocation: URL!

    init() {
        let documentsURL = try! fileManager.url(for: .documentDirectory, in: .userDomainMask, appropriateFor: nil, create: true)
        do {
            rootLocation = try fetchOrCreateFilePath(locationToCreate: documentsURL, pathComponent: "Recordings")
        } catch {
            debugPrint("Error setting locations: \(error)")
        }
    }

    private func fetchOrCreateFilePath(locationToCreate root: URL? = nil, pathComponent: String) throws -> URL {
        var rootDirectory: URL
        if let _root = root {
            rootDirectory = _root
        } else {
            rootDirectory = rootLocation
        }
        let directory = rootDirectory.appendingPathComponent(pathComponent)

        var directoryPath: String = ""
        if #available(iOS 16.0, *) {
            directoryPath = directory.path(percentEncoded: false)
        } else {
            directoryPath = directory.path
        }
        if !fileManager.fileExists(atPath: directoryPath) {
            try fileManager.createDirectory(at: directory, withIntermediateDirectories: true, attributes: nil)
            return directory
        } else {
            return directory
        }
    }
    
    func getRootDirectory() -> URL {
        rootLocation
    }

    func saveAudioFile(with data: Data, to: URL, fileName: String) {
        let fileURL = to.appendingPathComponent(fileName)
        do {
            try data.write(to: fileURL)
            print("Audio file saved at \(fileURL)")
        } catch {
            print("Error saving audio file: \(error)")
        }
    }
}
