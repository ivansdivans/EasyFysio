//
//  TrainingPlan.swift
//  EasyFysio
//
//  Created by Ivans Mihailovs on 08/11/2025.
//

import Foundation
import SwiftData

enum DayOfTheWeek: String, CaseIterable, Codable {
    case monday = "Monday"
    case tuesday = "Tuesday"
    case wednesday = "Wednesday"
    case thursday = "Thursday"
    case friday = "Friday"
    case saturday = "Saturday"
    case sunday = "Sunday"
}

enum ExerciseGroup: String, CaseIterable, Codable {
    case warmup = "Warmup"
    case blockOne = "Block One"
    case restBlockOne = "Rest B1"
    case blockTwo = "Bloc Two"
    case restBlockTwo = "Rest B2"
    case cooldown = "Cooldown"
}

@Model
final class TrainingPlan: Identifiable {
    var id: String
    var name: String
    var dayOfTheWeek: DayOfTheWeek
    var exerciseGroup: ExerciseGroup
    var numberOfSets: Int
    var restBetweenSets: TimeInterval
    var exercises: [ExerciseItem]
    
    init(
        name: String,
        dayOfTheWeek: DayOfTheWeek,
        exerciseGroup: ExerciseGroup,
        numberOfSets: Int,
        restBetweenSets: TimeInterval,
        exercises: [ExerciseItem]
    ) {
        self.id = UUID().uuidString
        self.name = name
        self.dayOfTheWeek = dayOfTheWeek
        self.exerciseGroup = exerciseGroup
        self.numberOfSets = numberOfSets
        self.restBetweenSets = restBetweenSets
        self.exercises = exercises
    }
}
