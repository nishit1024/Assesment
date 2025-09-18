//
//  ContentView.swift
//  Assessment
//
//  Created by Nishit Panchal on 16/09/25.
//

import SwiftUI

struct ContentView: View {
    let taskList: [TaskType] = [.raiseToListen, .raiseToRecord, .autoNightMode]

    var body: some View {
        NavigationView {
            VStack {
                List {
                    Section("Task List") {
                        ForEach(taskList, id: \.rawValue) { item in
                            NavigationLink(destination: taskRow(item)) {
                                Text(item.rawValue)
                            }
                        }
                    }
                }
            }
        }
    }

    @ViewBuilder func taskRow(_ item: TaskType) -> some View {
        Group {
            switch item {
            case .raiseToListen:
                RaiseToListenAudioView()
            case .raiseToRecord:
                RaiseToRecordView()
            case .pauseMusicWhileRecording:
                EmptyView()
            case .autoNightMode:
                ScheduleThemeView()
            }
        }
        .navigationTitle(item.rawValue)
    }
}

#Preview {
    ContentView()
}
