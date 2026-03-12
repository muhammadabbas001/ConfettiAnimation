//
//  ConfettiViewModifier.swift
//  Confetti
//
//  Created by Muhammad Abbas on 12/03/2026.
//

import SwiftUI

struct ConfettiViewModifier: ViewModifier {
    @Binding var counter: Int
    
    var angle: CGFloat = CGFloat.pi / 2
    var colors: [UIColor] = [UIColor.red, .green, .systemTeal, .yellow, .orange, .purple]
    var size: CGSize = CGSize(width: 25, height: 25)
    var scale: CGFloat = 0.3
    var numToEmitRange: ClosedRange<Int> = 10...20
    var images: [UIImage] = [AMImage(named: "rectangle")!]
    
    public func body(content: Content) -> some View {
        ZStack {
            content
            ConfettiView(counter: $counter,
                         angle: angle,
                         colors: colors,
                         size: size,
                         scale: scale,
                         numToEmitRange: numToEmitRange,
                         images: images)
                .contentShape(.circle)
                .allowsHitTesting(false)
        }
    }
}
