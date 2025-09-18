//
//  RecordingHelper.swift
//  Assessment
//
//  Created by Nishit Panchal on 18/09/25.
//

import AVFoundation
import SwiftUI

protocol RecorderDelegate {
    var fileManager: Filemanager? { get set }

    func startRecording()
    func stopRecording()
    func resetProximity()
}

protocol MediaActionDelegate {
    func didPlayRecording(_ audioInstance: AudioObject)
}

class RecordingManager: ObservableObject {
    private var audioRecorder: AVAudioRecorder?
    private var recordingURL: URL?

    var fileManager: Filemanager?
    var delegate: MediaActionDelegate?

    // MARK: - Initialization

    init(_ delegate: MediaActionDelegate? = nil) {
        self.delegate = delegate
        AudioPermission.checkMicrophonePermission { [weak self] isGranted in
            guard let self = self else { return }
            if isGranted {
                // Here check for location permission
                fileManager = Filemanager()
                configureAudioSession()
                DispatchQueue.main.async {
                    self.addProximityNotificationObserver()
                    self.enableProximitrySensor(true)
                }
            }
        }
    }

    // MARK: - DeInitialization

    deinit {
        UIDevice.current.isProximityMonitoringEnabled = false
        removeObserver()
    }

    private func removeObserver() {
        NotificationCenter.default.removeObserver(self,
                                                  name: UIDevice.proximityStateDidChangeNotification,
                                                  object: nil)
    }
}

// MARK: - Media Object Delegate

extension RecordingManager: MediaObjectDelegate {
    func configureAudioSession() {
        let session = AVAudioSession.sharedInstance()
        do {
            try session.setCategory(.playAndRecord, mode: .voiceChat, options: [])
            try session.setActive(true)
            try session.overrideOutputAudioPort(.speaker)
        } catch {
            print("Failed to configure AVAudioSession: \(error)")
        }
    }

    func handleProximityChange() {
        if UIDevice.current.proximityState {
            startRecording()
        } else {
            stopRecording()
        }
    }
}

// MARK: - RecorderDelegate

extension RecordingManager: RecorderDelegate {
    func startRecording() {
        guard let root = fileManager?.getRootDirectory() else { return }
        let filename = "recording-\(Date().timeIntervalSince1970).m4a"
        let url = root.appendingPathComponent(filename)
        recordingURL = url

        let settings: [String: Any] = [
            AVFormatIDKey: Int(kAudioFormatMPEG4AAC),
            AVSampleRateKey: 44100,
            AVNumberOfChannelsKey: 1,
            AVEncoderAudioQualityKey: AVAudioQuality.high.rawValue,
        ]

        do {
            audioRecorder = try AVAudioRecorder(url: url, settings: settings)
            audioRecorder?.prepareToRecord()
            audioRecorder?.record()
            debugPrint("Recording started at \(url)")
        } catch {
            debugPrint("Recording failed: \(error)")
        }
    }

    func stopRecording() {
        audioRecorder?.stop()
        audioRecorder = nil
        if let url = recordingURL {
            let item = AudioObject(fileName: .none, fileType: .m4a, url: url)
            delegate?.didPlayRecording(item)
        }
    }

    func resetProximity() {
        removeObserver()
        addProximityNotificationObserver()
        enableProximitrySensor(true)
    }
}
