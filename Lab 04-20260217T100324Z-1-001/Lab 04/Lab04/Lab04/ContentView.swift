//
//  ContentView.swift
//  Lab04
//
//  Created by macos on 4/2/26.
//

import SwiftUI

struct ContentView: View {
    @EnvironmentObject var authVM: AuthViewModel
    @StateObject private var firestoreManager = FirestoreManager()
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
            .navigationBarItems(
                leading: Button("Sign Out") { authVM.signOut() },
                trailing: Button("Add") { showingAddNote.toggle() }
            )
            .sheet(isPresented: $showingAddNote) {
                AddNoteView(firestoreManager: firestoreManager)
            }
            .onAppear {
                // Only fetch notes if user is signed in
                if authVM.isSignedIn {
                    firestoreManager.getNotes()
                }
            }
            // Also fetch notes if login state changes
            .onChange(of: authVM.isSignedIn) { signedIn in
                if signedIn {
                    firestoreManager.getNotes()
                } else {
                    firestoreManager.notes.removeAll()
                }
            }
        }
    }
}
