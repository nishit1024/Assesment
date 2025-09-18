//
//  PermissionHelper.swift
//  Assessment
//
//  Created by Nishit Panchal on 18/09/25.
//

import AVFoundation
import Foundation

class AudioPermission {
    static var isAudioPermissionGranted: Bool {
        return checkRecordingPermission()
    }

    private class func checkRecordingPermission() -> Bool {
        if #available(iOS 17.0, *) {
            return AVAudioApplication.shared.recordPermission == .granted
        } else {
            // Fall back version
            return AVAudioSession.sharedInstance().recordPermission == .granted
        }
    }

    class func checkMicrophonePermission(completion: @escaping (Bool) -> Void) {
        if #available(iOS 17.0, *) {
            switch AVAudioApplication.shared.recordPermission {
            case .undetermined:
                AVAudioApplication.requestRecordPermission(completionHandler: completion)
            default:
                completion(checkRecordingPermission())
            }
        } else {
            switch AVAudioSession.sharedInstance().recordPermission {
            case .undetermined:
                AVAudioSession.sharedInstance().requestRecordPermission(completion)
                break
            default:
                completion(checkRecordingPermission())
            }
        }
    }
}
