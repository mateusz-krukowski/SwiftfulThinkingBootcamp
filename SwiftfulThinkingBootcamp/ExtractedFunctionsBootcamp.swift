//
//  ExtractedFunctionsBootcamp.swift
//  SwiftfulThinkingBootcamp
//
//  Created by Mateusz on 19/08/2026.
//

import SwiftUI

struct ExtractedFunctionsBootcamp: View {
    
    @State var backgroundColor: Color = Color.pink
    
    var body: some View {
        ZStack {
            //background
            backgroundColor.edgesIgnoringSafeArea(.all)
            
            //content
            contentLayer
            
        }
    }
    
    var contentLayer: some View {
        VStack {
            Text("Title").font(.largeTitle)
            
            Button(action:  {
                buttonPressed()
            }, label: {
                Text("Press me")
                    .font(.headline)
                    .foregroundStyle(.white)
                    .padding()
                    .background(.black)
                    .cornerRadius(10)
            })
        }
        
    }
    
    func buttonPressed() {
        backgroundColor = backgroundColor == Color.pink ? Color.yellow : Color.pink
    }
}

#Preview {
    ExtractedFunctionsBootcamp()
}
