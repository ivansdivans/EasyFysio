//
//  ContentView.swift
//  EasyFysio
//
//  Created by Ivans Mihailovs on 18/10/2025.
//

import SwiftUI
import SwiftData

struct ContentView: View {
    
    var body: some View {
        TabView {
            Tab("Train", systemImage: "figure.highintensity.intervaltraining.circle.fill") {
                TrainingPlanView()
            }
            Tab("Clock", systemImage: "timer.circle.fill") {
                TimerView()
            }
            Tab("Benchmark", systemImage: "ruler.fill") {
                BenchmarkView()
            }
        }
    }
}

#Preview {
    ContentView()
}
