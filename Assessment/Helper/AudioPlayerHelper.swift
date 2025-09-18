//
//  AudioPlayerHelper.swift
//  Assessment
//
//  Created by Nishit Panchal on 16/09/25.
//

import AVFoundation
import UIKit

protocol AudioPlayerDelegate {
    var isPlayingPublisher: Published<Bool>.Publisher { get }
    var currentTimePublisher: Published<TimeInterval>.Publisher { get }
    var durationPublisher: Published<TimeInterval>.Publisher { get }

    func loadAudio(_ item: any MediaObject)
    func play()
    func pause()
    func stop()
    func seek(to time: TimeInterval)
}

class MediaPlayerHelper: ObservableObject {
    @Published var isPlaying: Bool = false
    @Published var currentTime: TimeInterval = 0
    @Published var duration: TimeInterval = 1

    var isPlayingPublisher: Published<Bool>.Publisher { $isPlaying }
    var currentTimePublisher: Published<TimeInterval>.Publisher { $currentTime }
    var durationPublisher: Published<TimeInterval>.Publisher { $duration }

    private var audioPlayer: AVAudioPlayer?
    private var timer: Timer?
    private var subjectDetails: AudioObject?
    fileprivate var enableProximity: Bool = false

    // MARK: - Initialization

    init(_ enableProximity: Bool = true) {
        self.enableProximity = enableProximity
        if enableProximity {
            configureAudioSession()
            addProximityNotificationObserver()
        }
    }

    // MARK: - DeInitialization

    deinit {
        UIDevice.current.isProximityMonitoringEnabled = false
        NotificationCenter.default.removeObserver(self,
                                                  name: UIDevice.proximityStateDidChangeNotification,
                                                  object: nil)
    }

    // MARK: - Private Methods

    private func startTimer() {
        stopTimer()
        timer = Timer.scheduledTimer(withTimeInterval: 0.5, repeats: true) { [weak self] _ in
            guard let self = self, let player = self.audioPlayer else { return }
            self.currentTime = player.currentTime
            if !player.isPlaying {
                self.isPlaying = false
                self.stopTimer()
                enableProximitrySensor(isPlaying)
            }
        }
    }

    private func stopTimer() {
        timer?.invalidate()
        timer = nil
    }
}

// MARK: - Media Object Delegate

extension MediaPlayerHelper: MediaObjectDelegate {
    func configureAudioSession() {
        do {
            let session = AVAudioSession.sharedInstance()
            try session.setCategory(.playAndRecord, mode: .voiceChat, options: [])
            try session.setActive(true)
            try session.overrideOutputAudioPort(.speaker)
        } catch {
            debugPrint("Failed to configure AVAudioSession: \(error)")
        }
    }

    func handleProximityChange() {
        let session = AVAudioSession.sharedInstance()
        do {
            if UIDevice.current.proximityState {
                try session.overrideOutputAudioPort(.none)
            } else {
                try session.overrideOutputAudioPort(.speaker)
            }
        } catch {
            debugPrint("Failed to change audio route: \(error)")
        }
    }
}

// MARK: - Audio Player Delegate

extension MediaPlayerHelper: AudioPlayerDelegate {
    func loadAudio(_ item: any MediaObject) {
        guard let url = item.fetchFile() else { return }
        if let audioItem = item as? AudioObject {
            subjectDetails = audioItem
        }
        do {
            audioPlayer = try AVAudioPlayer(contentsOf: url)
            duration = audioPlayer?.duration ?? 1
            audioPlayer?.volume = 1
            audioPlayer?.prepareToPlay()
        } catch {
            debugPrint("Error loading audio: \(error.localizedDescription)")
        }
    }

    func play() {
        audioPlayer?.play()
        startTimer()
        isPlaying = true
        if enableProximity {
            enableProximitrySensor(isPlaying)
        }
    }

    func pause() {
        audioPlayer?.pause()
        stopTimer()
        isPlaying = false
        if enableProximity {
            enableProximitrySensor(isPlaying)
        }
    }

    func seek(to time: TimeInterval) {
        audioPlayer?.currentTime = time
        currentTime = time
    }

    func stop() {
        audioPlayer?.stop()
        audioPlayer = nil
        stopTimer()
        isPlaying = false
        enableProximitrySensor(false)
    }
}
