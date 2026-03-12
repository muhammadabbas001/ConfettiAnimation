//
//  ConfettiView.swift
//  Confetti
//
//  Created by Muhammad Abbas on 12/03/2026.
//

import SwiftUI
import SpriteKit

struct TransparentSpriteView: UIViewRepresentable {
    let scene: SKScene

    func makeUIView(context: Context) -> SKView {
        let skView = SKView(frame: .zero)
        skView.backgroundColor = .clear
        skView.presentScene(scene)
        skView.ignoresSiblingOrder = true
        return skView
    }

    func updateUIView(_ uiView: SKView, context: Context) {
        
    }
}

struct ConfettiView: View {
    @State private var emitterScene: SKScene
    @State private var emitters: [SKEmitterNode]
    @State private var preloadedTextures: [SKTexture] = []
    
    @Binding var counter: Int
    
    var angle: CGFloat
    var colors: [UIColor]
    var size: CGSize
    var scale: CGFloat
    var numToEmitRange: ClosedRange<Int>
    var images: [UIImage]

    init(
        counter: Binding<Int>,
        angle: CGFloat = CGFloat.pi / 2,
        colors: [UIColor] = [UIColor.red, .green, .systemTeal, .yellow, .orange, .purple],
        size: CGSize = CGSize(width: 25, height: 25),
        scale: CGFloat = 0.3,
        numToEmitRange: ClosedRange<Int> = 10...20,
        images: [UIImage] = [AMImage(named: "ribbon")!]
    ) {
        let scene = SKScene()
        scene.size = CGSize(width: 300, height: 400)
        scene.scaleMode = .fill
        scene.backgroundColor = .clear
        emitters = []
        self.emitterScene = scene
        _counter = counter
        self.angle = angle
        self.colors = colors
        self.size = size
        self.scale = scale
        self.numToEmitRange = numToEmitRange
        self.images = images
    }
    
    var body: some View {
        ZStack {
            TransparentSpriteView(scene: emitterScene)
            .ignoresSafeArea()
        }
        .onAppear {
            preloadTextures()
        }
        .onChange(of: counter) { newValue in
            if newValue > 0 {
                createEmitter(angle: angle, colors: colors, size: size, scale: scale, numToEmitRange: numToEmitRange, textures: preloadedTextures)
            }
        }
    }
}

extension ConfettiView {
    func preloadTextures() {
        if preloadedTextures.isEmpty {
            let initialImages = images.isEmpty ? [AMImage(named: "ribbon")!] : images
            preloadedTextures = initialImages.map { SKTexture(image: $0) }
            SKTexture.preload(preloadedTextures) {
                let dummyEmitter = SKEmitterNode()
                dummyEmitter.particleTexture = preloadedTextures.first
                dummyEmitter.particleBirthRate = 0
                dummyEmitter.numParticlesToEmit = 0
                dummyEmitter.particleLifetime = 0
                emitterScene.addChild(dummyEmitter)
            }
        }
    }

    func createEmitter(
        angle: CGFloat,
        colors: [UIColor],
        size: CGSize,
        scale: CGFloat,
        numToEmitRange: ClosedRange<Int>,
        textures: [SKTexture]
    ) {
        emitters.removeAll()
        for index in 0...colors.count-1 {
            let particleEmitter = SKEmitterNode()
            let particleTexture = textures.randomElement()

            particleEmitter.particleTexture = particleTexture
            particleEmitter.particleColor = colors[index]
            particleEmitter.particleColorSequence = nil
            particleEmitter.particleBirthRate = 20
            particleEmitter.numParticlesToEmit = .random(in: numToEmitRange)
            particleEmitter.particleLifetime = 5
            particleEmitter.particlePosition = CGPoint(x: emitterScene.size.width / 2, y: emitterScene.size.height / 2) // 发射器的位置
            particleEmitter.emissionAngle = angle
            particleEmitter.emissionAngleRange = CGFloat.pi / 2
            particleEmitter.particleSpeed = 350
            particleEmitter.particleSpeedRange = 100
            particleEmitter.yAcceleration = -400
            particleEmitter.particleAlpha = 2.5
            particleEmitter.particleAlphaRange = 0.3
            particleEmitter.particleSize = size
            particleEmitter.particleScale = scale
            particleEmitter.particleScaleRange = 0.2
            particleEmitter.particleRotationSpeed = .pi / 6
            particleEmitter.particleRotationRange = .pi * 2
            particleEmitter.particleColorBlendFactor = 1
            particleEmitter.particleBlendMode = .alpha
            
            let removeAction = SKAction.sequence([
                SKAction.wait(forDuration: TimeInterval(particleEmitter.particleLifetime + 1)),
                SKAction.removeFromParent()
            ])
            particleEmitter.run(removeAction)
            
            emitters.append(particleEmitter)
        }
        for emitter in self.emitters {
            emitterScene.addChild(emitter)
        }
    }
}

public func AMImage(named name: String) -> UIImage? {
    let image = UIImage(named: name)
    return image
}
