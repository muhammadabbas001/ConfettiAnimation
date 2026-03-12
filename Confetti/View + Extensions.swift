//
//  View + Extensions.swift
//  Confetti
//
//  Created by Muhammad Abbas on 12/03/2026.
//

import SwiftUI

extension View {
    /// Adds a confetti effect to the view hierarchy.
    ///
    /// - Parameters:
    ///   - counter: A binding to an integer that triggers confetti emission when changed.
    ///   - angle: The angle at which the confetti will be emitted, measured in radians. Default is pi/2 (90 degrees).
    ///   - colors: An array of `UIColor` values representing the colors of the confetti. Default includes red, green, system teal, yellow, orange, and purple.
    ///   - size: The size of each confetti piece. Default is 25x25 points.
    ///   - scale: The initial scale of the confetti particles. Default is 0.3.
    ///   - numToEmitRange: A closed range of integers specifying the number of particles to emit. Default range is 10 to 20.
    ///   - images: An array of `UIImage` objects representing the images for the confetti. Default includes a ribbon image.
    /// - Returns: A view with the confetti effect applied.
    public func confetti(
        counter: Binding<Int>,
        angle: CGFloat = CGFloat.pi / 2,
        colors: [UIColor] = [UIColor.red, .green, .systemTeal, .yellow, .orange, .purple],
        size: CGSize = CGSize(width: 25, height: 25),
        scale: CGFloat = 0.3,
        numToEmitRange: ClosedRange<Int> = 10...20,
        images: [UIImage] = [AMImage(named: "rectangle")!]
    ) -> some View {
        self.modifier(ConfettiViewModifier(counter: counter, angle: angle, colors: colors, size: size, scale: scale, numToEmitRange: numToEmitRange, images: images))
    }
}
