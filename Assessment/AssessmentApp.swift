//
//  AssessmentApp.swift
//  Assessment
//
//  Created by Nishit Panchal on 16/09/25.
//

import SwiftUI

@main
struct AssessmentApp: App {
    @StateObject private var themeManager = ThemeManager()

    var body: some Scene {
        WindowGroup {
            ContentView()
                .environmentObject(themeManager)
                .preferredColorScheme(themeManager.colorScheme)
        }
    }
}
