import Testing
@testable import PerfectPitch
import Foundation

let sampleRate: Float = 48000 // hz
let samples: [Float] = [1, -1, 1, -1, 1] // samples
let N_good = 2
let N_bad = 1

@Test func scoring() async throws {
    let good = score(samples: samples, timePeriodN: N_good)
    let bad = score(samples: samples, timePeriodN: N_bad)
    
    print(good)
    print(bad)
    
    #expect(good == 3.0)
    #expect(bad == -4.0)
}

@Test func picker() async throws {
    let result = picker(sampleRate: sampleRate, samples: samples, smallestN: 1, largestN: 4)
    print(result)
    #expect(result == 24000)
}

// Write a test that builds 2048 samples of a 110 Hz sine wave at 48000 samples per second, then ask picker for its pitch, searching N from 145 to 586.
@Test func realFeed() async throws {
    // let sampleRate: Float = 44100 // hz
    var time: Float = 0
    let noteHz: Float = 110 // hz
    var samples: [Float] = []
    
    for n in (0..<2048) {
        time = Float(n)/sampleRate
        let sample = sinf(2 * Float.pi * time * noteHz)
        samples.append(sample) // [1, -1, 1, -1, 1, ... 2048 elements]
    }
    
    let result = picker(sampleRate: sampleRate, samples: samples, smallestN: 145, largestN: 586)
    print(result)
}
