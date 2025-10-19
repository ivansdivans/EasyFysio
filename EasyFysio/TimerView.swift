//
//  TimerView.swift
//  EasyFysio
//
//  Created by Ivans Mihailovs on 19/10/2025.
//

import SwiftUI

struct TimerView: View {
    var body: some View {
        Button {
            startTimer()
        } label: {
            Text("Start the timer!")
        }
    }
    
    func startTimer() {
        print("starting timer")
        print("1")
        print("2")
        print("3")
        print("timer running...")
        print("timer will stop in")
        print("3")
        print("2")
        print("1")
        print("time us up!")
    }
}

#Preview {
    TimerView()
}
