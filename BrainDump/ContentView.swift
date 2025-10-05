//
//  ContentView.swift
//  BrainDump
//
//  Created by Maria Rachel on 10/5/25.
//

import SwiftUI

struct ContentView: View {
    @State var notes: [String] = ["Note 1", "Note 2", "Note 3"]
    @State var isSelecting: Bool = false
    @State var selectedNotes: Set<String> = []
    
    var body: some View {
        NavigationView {
            VStack {
                ScrollView {
                    ForEach(notes, id: \.self) { note in
                        VStack {
                            Text(note)
                                .font(.headline)
                                .frame(maxWidth: .infinity, alignment: .leading)
                                .padding(40)
                        }
                        .padding()
                        .background(Color.white)
                        .cornerRadius(30)
                        .overlay(RoundedRectangle(cornerRadius:30).stroke(isSelecting ? (selectedNotes.contains(note) ? .blue : .blue.opacity(0.3)) : .gray.opacity(0.5), lineWidth: 2))
                        .onTapGesture {
                            if isSelecting {
                                if selectedNotes.contains(note) {
                                    selectedNotes.remove(note)
                                } else {
                                    selectedNotes.insert(note)
                                }
                            }
                        }
                    }
                    
                    
                }
                
                HStack {
                    Button(action: {
                        isSelecting.toggle()
                    }) {
                        Image(systemName: isSelecting ? "checkmark.circle.fill" : "checkmark.circle")
                            .font(.system(size: 30))
                    }
                    
                    Spacer()
                    
                    Button(action: {
                        notes.append("New Note")
                    }) {
                        Image(systemName: "plus")
                            .font(.system(size: 30))
                    }
                    
                    Spacer()
                    
                    Button(action: {
                        notes.removeAll { selectedNotes.contains($0)}
                        selectedNotes.removeAll()
                    }) {
                        Image(systemName: "trash")
                            .font(.system(size: 30))
                    }
                    .disabled(!isSelecting)
                }
                
            }
            .padding()
            
            .navigationTitle("BrainDump💭")
            
            
        }
        
    }
}

#Preview {
    ContentView()
}
