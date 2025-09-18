//
//  AudioPlayerView.swift
//  Assessment
//
//  Created by Nishit Panchal on 16/09/25.
//

import SwiftUI

struct AudioPlayerView: View {
    @StateObject var vm: AudioPlayerViewModel 

    var body: some View {
        VStack(spacing: 20) {
            Slider(
                value: Binding(
                    get: { vm.currentTime },
                    set: { newValue in vm.seek(to: newValue) }
                ),
                in: 0 ... (vm.duration)
            )

            HStack {
                Text(formatTime(vm.currentTime))
                Spacer()
                Text(formatTime(vm.duration))
            }
            .font(.caption)

            Button(action: {
                vm.playPause()
            }) {
                Image(systemName: vm.isPlaying ? "pause.circle.fill" : "play.circle.fill")
                    .resizable()
                    .frame(width: 60, height: 60)
                    .foregroundColor(.blue)
            }
        }
        .padding()
        .onDisappear {
            vm.stop()
        }
    }

    private func formatTime(_ time: TimeInterval) -> String {
        let minutes = Int(time) / 60
        let seconds = Int(time) % 60
        return String(format: "%d:%02d", minutes, seconds)
    }
}

//#Preview {
//    AudioPlayerView()
//}
