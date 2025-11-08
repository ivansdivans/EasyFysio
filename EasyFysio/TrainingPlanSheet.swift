//
//  TrainingPlanSheet.swift
//  EasyFysio
//
//  Created by Ivans Mihailovs on 08/11/2025.
//

import SwiftUI
import SwiftData

struct TrainingPlanSheet: View {
    @Binding var isPresented: Bool
    @Environment(\.modelContext) private var context
    @Query private var trainingPlans: [TrainingPlan]
//    @State private var name: String
//    @State private var dayOfTheWeek: DayOfTheWeek
//    @State private var exerciseGroup: ExerciseGroup
//    @State private var numberOfSets: Int
//    @State private var restBetweenSets: TimeInterval
//    @State private var exercises: [ExerciseItem]
    
    var body: some View {
        Text(/*@START_MENU_TOKEN@*/"Hello, World!"/*@END_MENU_TOKEN@*/)
        // modal view has list of exercises with checkbox
        // in top right corner done
        // in top left corner cancel
        // swiping down also cancels
        // on done press, close modal and show list of chosen exercises
    }
}

#Preview {
    TrainingPlanSheet(
        isPresented: Binding(
            get: { return true },
            set: { _ in }
        )
    )
}
