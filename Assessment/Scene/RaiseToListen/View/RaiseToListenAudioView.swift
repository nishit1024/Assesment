//
//  RaiseToListenAudioView.swift
//  Assessment
//
//  Created by Nishit Panchal on 16/09/25.
//

import SwiftUI

struct RaiseToListenAudioView: View {
    var body: some View {
        ZStack(alignment: .center) {
            AudioPlayerView(vm: AudioPlayerViewModel(fetchAudioObject()))
        }
        .padding()
    }

    func fetchAudioObject() -> AudioObject {
        AudioObject(fileName: .sample1,
                    fileType: .mp3)
    }
}

#Preview {
    RaiseToListenAudioView()
}
