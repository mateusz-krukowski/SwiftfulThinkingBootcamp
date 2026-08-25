//
//  AnimationTimingBootcamp.swift
//  SwiftfulThinkingBootcamp
//
//  Created by Mateusz on 25/08/2026.
//

import SwiftUI

struct AnimationTimingBootcamp: View {
    
    @State var isAnimating: Bool = false
    let timing: Double = 10.0
    
    var body: some View {
        VStack {
            
            Button("Button: \(isAnimating.description)") {
                isAnimating = !isAnimating
            }
            
            RoundedRectangle(cornerRadius: 20.0)
                .frame(width: isAnimating ? 350: 50, height: 100)
                .animation(Animation.easeOut(duration: timing), value: isAnimating)
            
            RoundedRectangle(cornerRadius: 20.0)
                .frame(width: isAnimating ? 350: 50, height: 100)
                .animation(.linear(duration: timing), value: isAnimating)
            
            RoundedRectangle(cornerRadius: 20.0)
                .frame(width: isAnimating ? 350: 50, height: 100)
                .animation(.easeIn(duration: timing), value: isAnimating)
            
            RoundedRectangle(cornerRadius: 20.0)
                .frame(width: isAnimating ? 350: 50, height: 100)
                .animation(.easeInOut(duration: timing), value: isAnimating)
            
            RoundedRectangle(cornerRadius: 20.0)
                .frame(width: isAnimating ? 350: 50, height: 100)
                .animation(.spring(
                        response: 3.0,
                        dampingFraction: 0.5,
                        blendDuration: 1.0),
                    value: isAnimating)
            
            
            
            
        }
    }
}

#Preview {
    AnimationTimingBootcamp()
}
