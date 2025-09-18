//
//  RaiseToRecordVM.swift
//  Assessment
//
//  Created by Nishit Panchal on 18/09/25.
//

import Combine
import Foundation

class RaiseToRecordVM: ObservableObject {
    private var recorder: RecorderDelegate?
    @Published var recodingInstance: AudioObject?

    init() {
        recorder = RecordingManager(self)
    }

    func resetInstance() {
        recodingInstance = nil
        recorder = RecordingManager(self)
    }
}

extension RaiseToRecordVM: MediaActionDelegate {
    func didPlayRecording(_ audioInstance: AudioObject) {
        recodingInstance = audioInstance
    }
}
