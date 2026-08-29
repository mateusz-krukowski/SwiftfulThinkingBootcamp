//
//  NavigationViewBootcamp.swift
//  SwiftfulThinkingBootcamp
//
//  Created by Mateusz on 29/08/2026.
//

import SwiftUI

struct NavigationViewBootcamp: View {
    var body: some View {
        
        NavigationView {
            ScrollView {
                
                NavigationLink("Hello, World!") {
                            MyOtherScreen()
                }
                
                Text("Hello, World!")
                Text("Hello, World!")
                Text("Hello, World!")
                
            }
            .navigationTitle("All inboxes")
            .navigationBarTitleDisplayMode(.inline)
            .navigationBarItems(leading: Image(systemName: "person.fill"),
                                trailing:
                                    NavigationLink(destination: {},
                                       label: {
                                        Image(systemName: "gear")}
                                      ))
        }
    }
}

struct MyOtherScreen: View {
    
    @Environment(\.dismiss) var dismiss
    
    var body: some View {
        
        ZStack {
            Color.green.edgesIgnoringSafeArea(.all)
                .navigationTitle("Green Screen")
                .navigationBarHidden(true)
            
            VStack {
                Button("Back") {
                    dismiss()
                }
                Spacer()
                NavigationLink("Click here", destination: Text("Third Screen"))
                
            }
        }
    }
}

#Preview {
    NavigationViewBootcamp()
}
