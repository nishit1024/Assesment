//
//  VM.swift
//  Assessment
//
//  Created by Nishit Panchal on 16/09/25.
//

import Combine
import Foundation

class AudioPlayerViewModel: ObservableObject {
    @Published var isPlaying: Bool = false
    @Published var currentTime: TimeInterval = 0
    @Published var duration: TimeInterval = 1

    private var cancellable = Set<AnyCancellable>()
    private var timer: Timer?

    private var playable: AudioObject
    private var audiohelper: AudioPlayerDelegate?

    init(_ audioObject: AudioObject) {
        playable = audioObject
        audiohelper = MediaPlayerHelper(playable.url == nil)
        audiohelper?.loadAudio(playable)
        listeners()
    }

    private func listeners() {
        audiohelper?.durationPublisher
            .sink { [weak self] val in
                guard let self else { return }
                duration = val
            }
            .store(in: &cancellable)

        audiohelper?.currentTimePublisher
            .sink { [weak self] val in
                guard let self else { return }
                currentTime = val
            }
            .store(in: &cancellable)

        audiohelper?.isPlayingPublisher
            .sink { [weak self] val in
                guard let self else { return }
                isPlaying = val
            }
            .store(in: &cancellable)
    }

    func playPause() {
        if isPlaying {
            audiohelper?.pause()
        } else {
            audiohelper?.play()
        }
    }

    func seek(to time: TimeInterval) {
        audiohelper?.seek(to: time)
    }

    func stop() {
        audiohelper?.stop()
    }

    deinit {
        audiohelper = nil
    }
}
