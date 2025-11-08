//
//  TrainingPlanView.swift
//  EasyFysio
//
//  Created by Ivans Mihailovs on 19/10/2025.
//

import SwiftUI
import SwiftData

struct TrainingPlanView: View {
    // @Environment(\.modelContext) private var context
    // create new swiftdata model
    // @Query private var trainingPlan: TrainingPlan

    var body: some View {
        VStack {
            Button {
                createTraining()
            } label: {
                Text("Create training plan")
            }
        }
    }
    
    func createTraining() {
        print("training plan button pressed")
        // open modal
        // modal view has list of exercises with checkbox
        // in top right corner done
        // in top left corner cancel
        // swiping down also cancels
        // on done press, close modal and show list of chosen exercises
        
        // in top right corner of main screen button "Edit" which presents modal again
        // in edit modal selected exercises are on top
        // the rest of exercies below separated by devider
    }
}

#Preview {
    TrainingPlanView()
}
