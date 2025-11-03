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
    let container: ModelContainer
    
    init() {
        do {
            container = try ModelContainer(
                for: ExerciseItem.self,
                migrationPlan: ExerciseItemMigrationPlan.self
            )
        } catch {
            fatalError("Failed to initialize model container.")
        }
    }
    
    var body: some Scene {
        WindowGroup {
            ContentView()
        }
        .modelContainer(container)
    }
}
