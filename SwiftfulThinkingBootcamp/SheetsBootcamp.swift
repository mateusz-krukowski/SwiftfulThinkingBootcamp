//
//  SheetsBootcamp.swift
//  SwiftfulThinkingBootcamp
//
//  Created by Mateusz on 27/08/2026.
//

import SwiftUI

struct SheetsBootcamp: View {
    
    @State var showSheet: Bool = false
    
    var body: some View {
        ZStack {
            Color.green
                .edgesIgnoringSafeArea(.all)
            
            Button(action: {
                showSheet.toggle()
                
            },
               label: {
                Text("Button")
                .foregroundStyle(.green)
                .font(.headline)
                .padding(20)
                .background(Color.white.cornerRadius(10))
                
            })
            .fullScreenCover(isPresented: $showSheet) {
                SecondScreen()
            }
            
        }
    }
}


struct SecondScreen: View {
    
    @Environment(\.dismiss) var dismiss //!!!!!!!!!!!!!!!!!!!!
    
    var body: some View {
        
        ZStack(alignment: .topLeading) {
            Color.red
                .edgesIgnoringSafeArea(.all)
            
            Button(action: {
                dismiss()
            },
               label: {
                Image(systemName: "xmark")
                .foregroundStyle(.white)
                .font(.title)
                .padding(20)
                
                
            })
            
        }
    }
}

#Preview {
    SheetsBootcamp()
    //SecondScreen()
}
