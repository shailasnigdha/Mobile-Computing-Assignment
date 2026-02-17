//
//  ContentView.swift
//  Lab04
//
//  Created by macos on 17/2/26.
//

import Foundation
import SwiftUI

struct ContentView: View {
    @StateObject var firestoreManager = FirestoreManager()
    @EnvironmentObject var authVM: AuthViewModel
    @State private var showingAddNote = false
    
    var body: some View {
        NavigationView {
            List {
                ForEach(firestoreManager.notes) { note in
                    VStack(alignment: .leading) {
                        Text(note.title).font(.headline)
                        Text(note.content).font(.subheadline)
                    }
                }
                .onDelete { indexSet in
                    indexSet.forEach { index in
                        let note = firestoreManager.notes[index]
                        firestoreManager.deleteNote(note: note)
                    }
                }
            }
            .navigationTitle("My Notes")
            .navigationBarItems(leading: Button("Sign Out") {
                authVM.signOut()
            }, trailing: Button("Add") {
                showingAddNote.toggle()
            })
            .sheet(isPresented: $showingAddNote) {
                AddNoteView(firestoreManager: firestoreManager)
            }
            .onAppear {
                firestoreManager.getNotes()
            }
        }
    }
}
