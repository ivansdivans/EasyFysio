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
        var details: String
        var reps: Int
        var sets: Int
        
        init(name: String, details: String, reps: Int, sets: Int) {
            self.id = UUID().uuidString
            self.name = name
            self.details = details
            self.reps = reps
            self.sets = sets
        }
    }
}
