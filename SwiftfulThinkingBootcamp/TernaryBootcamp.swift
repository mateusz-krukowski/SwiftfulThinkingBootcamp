//
//  TernaryBootcamp.swift
//  SwiftfulThinkingBootcamp
//
//  Created by Mateusz on 23/08/2026.
//

import SwiftUI

struct TernaryBootcamp: View {
    
    @State var isStartingState: Bool = true
    
    var body: some View {
        
        VStack {
            Button("Button: \(isStartingState.description)") {
                isStartingState.toggle()
            }
            
            Text(isStartingState ? "Starting state" : "Ending State")
            
            RoundedRectangle(cornerRadius: 25.0)
                .fill(isStartingState ? .red : .blue)
                .frame(width: 200, height: 100)
            Spacer()
        }
    }
}

#Preview {
    TernaryBootcamp()
}
