//
//  ContentView.swift
//  Confetti
//
//  Created by Muhammad Abbas on 12/03/2026.
//

import SwiftUI

struct ContentView: View {
    
    @State private var confettiCounter = 0
    
    var body: some View {
        ZStack {
            Button("Start") {
                confettiCounter += 1
            }
            .confetti(counter: $confettiCounter)
        }
    }
}

#Preview {
    ContentView()
}
