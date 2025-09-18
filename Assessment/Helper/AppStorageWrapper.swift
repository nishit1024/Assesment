//
//  AppStorageWrapper.swift
//  Assessment
//
//  Created by Nishit Panchal on 18/09/25.
//

import SwiftUI

@propertyWrapper
struct AppStorageKey<T> {
    private let key: String
    private let defaultValue: T
    private let storage: UserDefaults

    init(_ key: String, defaultValue: T, storage: UserDefaults = .standard) {
        self.key = key
        self.defaultValue = defaultValue
        self.storage = storage
    }

    var wrappedValue: T {
        get {
            storage.object(forKey: key) as? T ?? defaultValue
        }
        set {
            storage.set(newValue, forKey: key)
        }
    }
}
