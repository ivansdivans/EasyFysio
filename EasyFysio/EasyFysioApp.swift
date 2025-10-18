//
//  EasyFysioApp.swift
//  EasyFysio
//
//  Created by Ivans Mihailovs on 18/10/2025.
//

import SwiftUI
import SwiftData

@main
struct EasyFysioApp: App {
    var body: some Scene {
        WindowGroup {
            ContentView()
        }
        .modelContainer(for: ExerciseItem.self)
    }
}
