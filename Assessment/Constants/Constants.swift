//
//  Constants.swift
//  Assessment
//
//  Created by Nishit Panchal on 16/09/25.
//

struct Constants {
}

enum TaskType: String {
    case raiseToListen = "Raise to Listen"
    case raiseToRecord = "Raise to Record"
    case pauseMusicWhileRecording = "Pause Music While Recording"
    case autoNightMode = "Auto Night Mode (Time-Based)"
}

enum File: String {
    case sample1 = "sample_1"
    case none = ""
}

enum FileFormat: String {
    case mp3
    case wave = "wav"
    case mp4
    case mov
    case m4a
}
