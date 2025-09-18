//
//  ThemeManager.swift
//  Assessment
//
//  Created by Nishit Panchal on 18/09/25.
//

import Combine
import SwiftUI

class ThemeManager: ObservableObject {
    @Published var colorScheme: ColorScheme = .light

    @AppStorageKey("themeStartTime", defaultValue: Date())
    var startTime: Date

    @AppStorageKey("themeEndTime", defaultValue: Date())
    var endTime: Date

    private var timer: AnyCancellable?

    init() {
        updateTheme()
        startTimer()
    }

    func updateTheme() {
        let now = Date()

        let isOvernight = endTime < startTime

        if isOvernight {
            if now >= startTime || now < endTime {
                colorScheme = .dark
            } else {
                colorScheme = .light
            }
        } else {
            if now >= startTime && now < endTime {
                colorScheme = .dark
            } else {
                colorScheme = .light
            }
        }
    }

    private func startTimer() {
        // reevaluate every 30 seconds to catch minute changes precisely
        timer = Timer.publish(every: 1, on: .main, in: .common)
            .autoconnect()
            .sink { [weak self] _ in
                self?.updateTheme()
            }
    }
}
