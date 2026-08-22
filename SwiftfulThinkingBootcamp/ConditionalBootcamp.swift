//
//  ConditionalBootcamp.swift
//  SwiftfulThinkingBootcamp
//
//  Created by Mateusz on 22/08/2026.
//

import SwiftUI

struct ConditionalBootcamp: View {
    
    @State var showCircle: Bool = true
    @State var showRect: Bool = true
    @State var isLoading: Bool = true
    
    var body: some View {
        
        VStack(spacing: 20) {
            
            Button("IS LOADING: \(isLoading.description)") {
                
                isLoading.toggle()
            }
            
            if isLoading {
                ProgressView()
            }
            
            
            else {
                Button("Circle button: \(showCircle.description)") {
                    showCircle.toggle()
                }
                
                Button("Circle rectangle: \(showRect.description)") {
                    showRect.toggle()
                }
                
                if showCircle {
                    Circle()
                        .frame(width: 100, height: 100)
                }
                if showRect {
                    Rectangle()
                        .frame(width: 100, height: 100)
                }
                if showRect && showCircle {
                    RoundedRectangle(cornerRadius: 25.0)
                        .frame(width: 200, height: 100)
                }
            }
            
            Spacer()
        }
    }
}

#Preview {
    ConditionalBootcamp()
}
