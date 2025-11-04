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
            Tab("Timer", systemImage: "timer") {
                TimerView()
            }
            Tab("Benchmark", systemImage: "ruler.fill") {
                BenchmarkView()
            }
            Tab("Catalog", systemImage: "book.pages.fill") {
                CatalogView()
            }
        }
    }
}

#Preview {
    ContentView()
}
