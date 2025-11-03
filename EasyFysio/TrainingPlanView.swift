//
//  TrainingPlanView.swift
//  EasyFysio
//
//  Created by Ivans Mihailovs on 19/10/2025.
//

import SwiftUI
import SwiftData

struct TrainingPlanView: View {
    // Layer between persistent store and objects in memory (facilitates CRUD operationsa)
    @Environment(\.modelContext) private var context
    @Query private var exercises: [ExerciseItem]
    @State private var newExerciseName: String = ""
    @State private var newExerciseDetails: String = ""
    @State private var newExerciseReps: Int = 0

    var body: some View {
        VStack {
            Text("Start here")
                .font(.title)

            TextField("Exercise name", text: $newExerciseName)
                .textFieldStyle(.roundedBorder)
                .submitLabel(.done)
                .accessibilityLabel("Exercise name input")
            TextField("Details", text: $newExerciseDetails)
                .textFieldStyle(.roundedBorder)
                .submitLabel(.done)
                .accessibilityLabel("Exercise details input")
            TextField("Reps", value: $newExerciseReps, format: .number)
                .textFieldStyle(.roundedBorder)
                .submitLabel(.done)
                .accessibilityLabel("Exercise reps input")

            Button {
                addExercise()
            } label: {
                Text("Add an exercise")
            }
            .disabled(
                newExerciseName.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty
                || newExerciseDetails.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty
                || newExerciseReps == 0
            )

            Spacer()
            Divider()
            Text("List of exercises")
                .font(.title)
            List {
                ForEach (exercises) { exercise in
                    VStack {
                        HStack {
                            Image(systemName: "figure.cooldown")
                                .imageScale(.large)
                                .foregroundStyle(.tint)
                            Text(exercise.name)
                            Text("\(exercise.reps)x")
                        }
                        Text(exercise.details)
                    }
                }
                .onDelete { indexes in
                    for index in indexes {
                        deleteExercise(exercises[index])
                    }
                }
            }
        }
        .padding()
    }
    
    func addExercise() {
        let item = ExerciseItem(
            name: newExerciseName,
            details: newExerciseDetails,
            reps: newExerciseReps
        )
        context.insert(item)
        newExerciseName = ""
        newExerciseDetails = ""
        newExerciseReps = 0
    }
    
    func deleteExercise(_ exercise: ExerciseItem) {
        context.delete(exercise)
    }
}

// TODO: add model context to preview
#Preview {
    TrainingPlanView()
}
