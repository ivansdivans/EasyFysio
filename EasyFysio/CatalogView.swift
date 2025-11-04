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

    var body: some View {
        VStack {
            Text("Catalog of exercises")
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
            }
        }
        .padding()
    }
}

#Preview {
    CatalogView()
}
