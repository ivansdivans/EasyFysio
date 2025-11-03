//
//  ExerciseItem.swift
//  EasyFysio
//
//  Created by Ivans Mihailovs on 18/10/2025.
//

import Foundation
import SwiftData

typealias ExerciseItem = ExerciseItemSchemeV2.ExerciseItem

enum ExerciseItemSchemeV1: VersionedSchema {
    /// the first number should change when something backward-incompatible is introduced
    /// the second number should change when adding functionality that is backwards compatible
    /// the third should change when you make bug fixes
    static var versionIdentifier = Schema.Version(1, 0, 0)
    
    static var models: [any PersistentModel.Type] {
        [ExerciseItem.self]
    }
    
    @Model
    final class ExerciseItem: Identifiable {
        var id: String
        var name: String
        
        init(name: String) {
            self.id = UUID().uuidString
            self.name = name
        }
    }
}

enum ExerciseItemSchemeV2: VersionedSchema {
    /// the first number should change when something backward-incompatible is introduced
    /// the second number should change when adding functionality that is backwards compatible
    /// the third should change when you make bug fixes
    static var versionIdentifier = Schema.Version(2, 0, 0)
    
    static var models: [any PersistentModel.Type] {
        [ExerciseItem.self]
    }
    
    @Model
    final class ExerciseItem: Identifiable {
        var id: String
        var name: String
        var details: String = ""
        var reps: Int = 0
        var sets: Int = 0
        
        init(
            name: String,
            details: String = "",
            reps: Int = 0,
            sets: Int = 0
        ) {
            self.id = UUID().uuidString
            self.name = name
            self.details = details
            self.reps = reps
            self.sets = sets
        }
    }
}

// MARK: Migration Plan
enum ExerciseItemMigrationPlan: SchemaMigrationPlan {
    static var schemas: [any VersionedSchema.Type] {
        // Place these in their version order, so SwiftData can migrate between versions in order
        [
            ExerciseItemSchemeV1.self,
            ExerciseItemSchemeV2.self
        ]
    }
    
    static let migrateV1toV2 = MigrationStage.custom(
        fromVersion: ExerciseItemSchemeV1.self,
        toVersion: ExerciseItemSchemeV2.self,
        willMigrate: { context in
            // Access V1 types here if you needed to normalize legacy data
            // e.g. trimming names, deduping, etc.
        }, didMigrate: { context in
            // Now the store uses V2; fetch V2 models and back-fill anything you want.
            // Because we set property defaults on the V2 model, this is optional.
            let allExerciseItems = try context.fetch(FetchDescriptor<ExerciseItemSchemeV2.ExerciseItem>())
            for item in allExerciseItems {
                if item.details.isEmpty { item.details = "Not provided" }
            }
            try context.save()
        }
    )
    
    static var stages: [MigrationStage] {
        [migrateV1toV2]
    }
}
