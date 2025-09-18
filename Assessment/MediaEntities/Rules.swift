//
//  Rules.swift
//  Assessment
//
//  Created by Nishit Panchal on 16/09/25.
//

import Foundation
import UIKit

protocol MediaObjectDelegate: AnyObject {
    func configureAudioSession()
    func enableProximitrySensor(_ enable: Bool)
    func addProximityNotificationObserver()
    func handleProximityChange()
}

extension MediaObjectDelegate {
    func enableProximitrySensor(_ enable: Bool) {
        let device = UIDevice.current
        device.isProximityMonitoringEnabled = enable
    }

    func addProximityNotificationObserver() {
        UIDevice.current.isProximityMonitoringEnabled = false
        NotificationCenter.default.addObserver(forName: UIDevice.proximityStateDidChangeNotification,
                                               object: nil,
                                               queue: .main) { [weak self] _ in
            guard let self else { return }
            self.handleProximityChange()
        }
    }
}
