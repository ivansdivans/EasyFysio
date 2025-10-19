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

    var body: some View {
        VStack {
            Text("Start here")
                .font(.title)

            TextField("Exercise name", text: $newExerciseName)
                .textFieldStyle(.roundedBorder)
                .submitLabel(.done)
                .onSubmit {
                    addExercise()
                }
                .accessibilityLabel("Exercise name input")

            Button {
                addExercise()
            } label: {
                Text("Add an exercise")
            }
            .disabled(newExerciseName.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty)

            Spacer()
            Divider()
            Text("List of exercises")
                .font(.title)
            List {
                ForEach (exercises) { exercise in
                    HStack {
                        Image(systemName: "figure.cooldown")
                            .imageScale(.large)
                            .foregroundStyle(.tint)
                        Text(exercise.name)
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
        let item = ExerciseItem(name: newExerciseName)
        context.insert(item)
        newExerciseName = ""
    }
    
    func deleteExercise(_ exercise: ExerciseItem) {
        context.delete(exercise)
    }
}

#Preview {
    TrainingPlanView()
}
