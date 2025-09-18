//
//  PlaybackModel.swift
//  Assessment
//
//  Created by Nishit Panchal on 18/09/25.
//

import Foundation

protocol MediaObject: Identifiable {
    var id: UUID { get set }
    var fileName: File { get set }
    var fileType: FileFormat { get set }
    var url: URL? { get set }
}

struct AudioObject: MediaObject {
    var id: UUID = UUID()
    var fileName: File
    var fileType: FileFormat
    var url: URL?
}

struct VideoObject: MediaObject {
    var id: UUID = UUID()
    var fileName: File
    var fileType: FileFormat
    var codex: String
    var size: String
    var url: URL?
}

extension MediaObject {
    func fetchFile() -> URL? {
        if let root = url {
            return root
        } else {
            guard let url = Bundle.main.url(forResource: fileName.rawValue,
                                            withExtension: fileType.rawValue) else { return nil }
            return url
        }
    }
}
