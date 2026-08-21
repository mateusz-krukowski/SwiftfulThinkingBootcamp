//
//  BindingBootcamp.swift
//  SwiftfulThinkingBootcamp
//
//  Created by Mateusz on 21/08/2026.
//

import SwiftUI

struct BindingBootcamp: View {
    
    @State var backgroundColor: Color = .green
    @State var title: String = "Title"
    
    var body: some View {
        ZStack {
            backgroundColor
                .edgesIgnoringSafeArea(.all)
            
            VStack {
                
                Text(title)
                    .foregroundStyle(.white)
                
                ButtonView(backgroundColor: $backgroundColor, title: $title)
            }
           
        }
    }
}

struct ButtonView: View {
    
    @Binding var backgroundColor: Color
    @Binding var title: String
    @State var buttonColor: Color = .blue
    
    var body: some View {
        Button(action: {
            backgroundColor = backgroundColor == .green ? .orange : .green
            buttonColor = buttonColor == .blue ? .pink : .blue
            title = "NEW TITLE"
        }, label: {
            Text("Button")
                .foregroundStyle(.white)
                .padding()
                .padding(.horizontal)
                .background(buttonColor)
                .cornerRadius(10)
            
        })
    }
}

#Preview {
    BindingBootcamp()
}
