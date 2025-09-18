//
//  ScheduleThemeView.swift
//  Assessment
//
//  Created by Nishit Panchal on 18/09/25.
//

import SwiftUI

struct ScheduleThemeView: View {
    @EnvironmentObject var themeManager: ThemeManager

    @State private var startTime = Date()
    @State private var endTime = Date().addingTimeInterval(60)

    var body: some View {
        VStack(spacing: 24) {
            VStack {
                Text("Current Schedule")
                    .font(.subheadline)
                    .foregroundColor(.gray)
                Text("\(formattedTime(themeManager.startTime)) → \(formattedTime(themeManager.endTime))")
                    .font(.title2)
                    .bold()
            }

            Divider()

            VStack(alignment: .leading, spacing: 16) {
                HStack {
                    Text("Start Time")
                        .bold()
                    DatePicker("",
                               selection: $startTime,
                               displayedComponents: .hourAndMinute)
                        .datePickerStyle(.compact)
                }
                HStack {
                    Text("End Time")
                        .bold()
                    DatePicker("",
                               selection: $endTime,
                               displayedComponents: .hourAndMinute)
                        .datePickerStyle(.compact)
                }
            }

            Button(action: {
                themeManager.startTime = startTime
                themeManager.endTime = endTime
                themeManager.updateTheme()
            }) {
                Text("Save Schedule")
                    .frame(maxWidth: .infinity)
                    .padding()
                    .foregroundColor(.white)
                    .background(Color.blue)
                    .cornerRadius(8)
            }
            Spacer()
        }
        .padding()
    }

    private func formattedTime(_ date: Date) -> String {
        let formatter = DateFormatter()
        formatter.timeStyle = .short
        return formatter.string(from: date)
    }
}

#Preview {
    ScheduleThemeView()
        .environmentObject(ThemeManager())
}
