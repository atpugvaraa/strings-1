// The Swift Programming Language
// https://docs.swift.org/swift-book

import Foundation

public enum Strings: CaseIterable {
    case ELo
    case A
    case D
    case G
    case B
    case EHi
    
    public var name: String {
        switch self {
        case .ELo:
            "E (lo)"
        case .A:
            "A"
        case .D:
            "D"
        case .G:
            "G"
        case .B:
            "B"
        case .EHi:
            "E (hi)"
        }
    }
    
    public var noteHertz: Float {
        switch self {
        case .ELo:
            82.4
        case .A:
            110.0
        case .D:
            146.8
        case .G:
            196
        case .B:
            246.9
        case .EHi:
            329.6
        }
    }
}

public func score(samples: [Float], timePeriodN: Int) -> Float {
    var scores: [Float] = []
    for n in 0..<(samples.count - timePeriodN) {
        let pairScore = samples[n] * samples[n + timePeriodN]
        scores.append(pairScore)
    }
    
    return scores.reduce(0) { total, score in
        total + score
    }
}

public func picker(sampleRate: Float, samples: [Float], smallestN: Int = 130, largestN: Int = 700) -> Float? {
    var bestScore: Float = 0
    var bestN: Float = Float(smallestN)
    let smallestNf: Float = Float(smallestN)
    
    bestScore = score(samples: samples, timePeriodN: smallestN)
    
    for N in smallestN...largestN {
        let currentScore = score(samples: samples, timePeriodN: N)
        
        if currentScore >= bestScore {
            bestScore = currentScore
            
            bestN = Float(N)
        }
    }
    
    let clarity = bestScore / score(samples: samples, timePeriodN: 0)
    
    if clarity > 0.5 && bestN != smallestNf {
        let noteHertz = sampleRate/bestN
        return noteHertz
    }
    
    return nil
}

public func closestString(hertz: Float) -> Strings {
    var best = Strings.ELo
    
    for string in Strings.allCases {
        if abs(string.noteHertz - hertz) < abs(best.noteHertz - hertz) {
            best = string
        }
    }
    
    return best
}

public func advice(hertz: Float) -> String {
    let string = closestString(hertz: hertz)
    let cents = 1200 * log2(hertz / string.noteHertz)
    
    if cents > -10 && cents < 10 {
        return "In tune"
    } else if cents < 0 {
        return "Tighten the string"
    } else {
        return "Loosen the string"
    }
}
