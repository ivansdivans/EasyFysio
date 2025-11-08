//
//  TrainingView.swift
//  EasyFysio
//
//  Created by Ivans Mihailovs on 19/10/2025.
//

import SwiftUI
import SwiftData

struct TrainingView: View {
    @Environment(\.modelContext) private var context
    @Query private var trainingPlans: [TrainingPlan]
    @State var showingTrainingPlanSheet: Bool = false

    var body: some View {
        NavigationView {
            VStack {
                Text("Training time")
            }
            .navigationTitle("Training")
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button {
                        showingTrainingPlanSheet = true
                        // in top right corner of main screen button "Edit" which presents modal again
                        // in edit modal selected exercises are on top
                        // the rest of exercies below separated by devider
                    } label: {
                        Image(systemName: "gearshape")
                        // if training plan does not exist, show "plus"
                        // if it exists, show "gearshape"
                    }
                }
            }
            .sheet(isPresented: $showingTrainingPlanSheet) {
                TrainingPlanSheet(isPresented: $showingTrainingPlanSheet)
            }
        }
    }
}

#Preview {
    TrainingView()
}
