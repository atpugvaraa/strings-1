//
//  ContentView.swift
//  strings(1)
//
//  Created by Aarav Gupta on 23/12/26.
//  https://github.com/atpugvaraa
//  https://x.com/atpugvaraa
//
    
import SwiftUI
import AudioPickup
import PerfectPitch

struct ContentView: View {
    @State private var access: Bool = false
    @State private var mic = Microphone()
    @State private var hertz: Float = 0
    
    var body: some View {
        VStack {
            Text("Hertz = \(hertz)")
                .font(.largeTitle)
            
            Text(closestString(hertz: hertz).name)
                .font(.largeTitle)
            
            Text(advice(hertz: hertz))
            
            Button("Load") {
                Task {
                    access = await requestPermission()
                    
                    do {
                        try mic.start { samples, sampleRate in
                            if let result = picker(sampleRate: sampleRate, samples: samples) {
                                Task { @MainActor in
                                    hertz = result
                                }
                            }
                        }
                    } catch {
                        print(error)
                    }
                }
            }
            .font(.largeTitle)
        }
        .padding()
    }
}

#Preview {
    ContentView()
}
