//
//  NewExerciseView.swift
//  EasyFysio
//
//  Created by Ivans Mihailovs on 08/11/2025.
//

import SwiftUI
import SwiftData

// TODO: rename to NewExerciseSheet
struct NewExerciseView: View {
    @Environment(\.modelContext) private var context
    @Query private var exercises: [ExerciseItem]
    @State private var newExerciseName: String = ""
    @State private var newExerciseDetails: String = ""
    @State private var newExerciseReps: Int = 0
    @Binding var isPresented: Bool
    
    var body: some View {
        VStack {
            Text("New Exercise")
                .font(.headline)
                .padding()
            
            Form {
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
                    createExercise()
                } label: {
                    ZStack {
                        RoundedRectangle(cornerRadius: 10)
                        Text("Add an exercise")
                            .foregroundStyle(.white)
                            .bold()
                            .padding()
                    }
                }
                .padding()
                .disabled(
                    newExerciseName.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty
                    || newExerciseDetails.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty
                    || newExerciseReps == 0
                )
            }
        }
    }
    
    func createExercise() {
        let item = ExerciseItem(
            name: newExerciseName,
            details: newExerciseDetails,
            reps: newExerciseReps
        )
        context.insert(item)
        
        isPresented = false
        newExerciseName = ""
        newExerciseDetails = ""
        newExerciseReps = 0
    }
}

#Preview {
    NewExerciseView(
        isPresented: Binding(
            get: { return true },
            set: { _ in }
        )
    )
}
