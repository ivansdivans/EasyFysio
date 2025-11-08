//
//  CatalogView.swift
//  EasyFysio
//
//  Created by Ivans Mihailovs on 04/11/2025.
//

import SwiftUI
import SwiftData

struct CatalogView: View {
    @Environment(\.modelContext) private var context
    @Query private var exercises: [ExerciseItem]
    @State var showingNewExerciseSheet: Bool = false

    var body: some View {
        NavigationView {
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
                .onDelete(perform: deleteExercise)
            }
            .navigationTitle("Catalog")
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button {
                        showingNewExerciseSheet = true
                    } label: {
                        Image(systemName: "plus")
                    }
                }
            }
            .sheet(isPresented: $showingNewExerciseSheet) {
                NewExerciseSheet(isPresented: $showingNewExerciseSheet)
            }
        }
    }
    
    func deleteExercise(_ indexSet: IndexSet) {
        for index in indexSet {
            let exercise = exercises[index]
            context.delete(exercise)
        }
    }
}

// TODO: add model context to preview
// watch https://www.hackingwithswift.com/quick-start/swiftdata/creating-editing-and-deleting-model-objects
#Preview {
    CatalogView()
}
