//
//  ExerciseItem.swift
//  EasyFysio
//
//  Created by Ivans Mihailovs on 18/10/2025.
//

import Foundation
import SwiftData

@Model
final class ExerciseItem: Identifiable {
    var id: String
    var name: String
    
    init(name: String) {
        self.id = UUID().uuidString
        self.name = name
    }
}
