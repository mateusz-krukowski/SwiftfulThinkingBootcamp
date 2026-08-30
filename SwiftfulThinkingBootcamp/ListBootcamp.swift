//
//  ListBootcamp.swift
//  SwiftfulThinkingBootcamp
//
//  Created by Mateusz on 30/08/2026.
//

import SwiftUI

struct ListBootcamp: View {
    
    @State var fruits: [String] = ["apple", "orange", "banana", "peach"]
    @State var veggies: [String] = ["tomato", "potato", "carrot"]
    
    var body: some View {
        
        NavigationView {
            List {
                Section(header: Text("Fruits")) {
                    ForEach(fruits, id: \.self) { i in
                        Text(i)
                            .foregroundColor(.white)
                            //.frame(maxWidth: .infinity, maxHeight: .infinity)
                            //.background (Color.pink)
                    }
                    .onDelete(perform: delete)
                    .onMove(perform: move)
                    .listRowBackground(Color.pink)
                }
                
                
                Section(header: Text("Veggies")) {
                    ForEach(veggies, id: \.self) { i in
                    Text(i)
                    }
                }
            }
            .foregroundColor(.purple)
            .listStyle(.grouped)
            .navigationTitle(Text("Grocery List"))
            .navigationBarItems(leading: EditButton(),
                                trailing: Button("Add") {
                fruits.append("coconut")
            })
            
        }.tint(.orange)
    }
    
    func delete(indexSet: IndexSet) {
        fruits.remove(atOffsets: indexSet)
    }
    
    func move(indices: IndexSet, newOffset: Int) {
        fruits.move(fromOffsets: indices, toOffset: newOffset)
    }
    
}

#Preview {
    ListBootcamp()
}
