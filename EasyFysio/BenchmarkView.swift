//
//  BenchmarkView.swift
//  EasyFysio
//
//  Created by Ivans Mihailovs on 19/10/2025.
//

import SwiftUI

struct BenchmarkView: View {
    var body: some View {
        VStack {
            Text("Benchmarks")
                .font(.title)
            List {
                Text("#1 Weighted pull ups")
                Text("#2 Half crimp on 20mm")
                Text("#3 Splits")
            }
        }
    }
}

#Preview {
    BenchmarkView()
}
