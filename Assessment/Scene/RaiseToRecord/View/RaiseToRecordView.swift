//
//  RaiseToRecordView.swift
//  Assessment
//
//  Created by Nishit Panchal on 18/09/25.
//

import SwiftUI

struct RaiseToRecordView: View {
    @StateObject private var vm = RaiseToRecordVM()

    var body: some View {
        ZStack {
            VStack(spacing: 20) {
                if let instance = vm.recodingInstance {
                    AudioPlayerView(vm: AudioPlayerViewModel(instance))
                    Button("Reset Recording") {
                        vm.resetInstance()
                    }
                } else {
                    Text("Hold your phone to your ear to record!")
                }
            }
        }
    }
}

#Preview {
    RaiseToRecordView()
}
