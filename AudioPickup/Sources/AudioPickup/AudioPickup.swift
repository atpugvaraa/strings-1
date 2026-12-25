// The Swift Programming Language
// https://docs.swift.org/swift-book

import AVFAudio

public final class Microphone {
    public init() {}
    
    private let engine = AVAudioEngine()
    
    
    public func start(onSamples: @escaping @Sendable ([Float], Float) -> Void) throws {
        let input = engine.inputNode
        let format = input.outputFormat(forBus: .zero)
        
        // Tap -> Call me with each sound
        input.installTap(onBus: .zero, bufferSize: 4096, format: format) { buffer, _ in
            guard let channels = buffer.floatChannelData else { return }
            let samples = Array(UnsafeBufferPointer(start: channels[0], count: Int(buffer.frameLength)))
            onSamples(samples, Float(format.sampleRate))
        }
        
        try engine.start()
    }
}

public func requestPermission() async -> Bool {
    await AVAudioApplication.requestRecordPermission()
}
