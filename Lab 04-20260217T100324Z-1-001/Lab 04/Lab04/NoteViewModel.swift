//
//  NoteViewModel.swift
//  Lab04
//
//  Created by macos on 4/2/26.
//

import Foundation
import FirebaseFirestore
import FirebaseFirestoreSwift
import FirebaseAuth

struct Note: Identifiable, Codable {
    @DocumentID var id: String?
    var title: String
    var content: String
}

class FirestoreManager: ObservableObject {
    private var db = Firestore.firestore()
    @Published var notes = [Note]()

    private var userId: String? {
        Auth.auth().currentUser?.uid
    }

    private var notesCollection: CollectionReference? {
        guard let uid = userId else { return nil }
        return db.collection("users").document(uid).collection("notes")
    }

    func addNote(title: String, content: String) {
        guard let collection = notesCollection else { return }
        let data: [String: Any] = ["title": title, "content": content]
        collection.addDocument(data: data) { error in
            if let error = error {
                print("Error adding note: \(error)")
            } else {
                print("Note added successfully!")
            }
        }
    }

    func getNotes() {
        guard let collection = notesCollection else { return }
        collection.order(by: "title").addSnapshotListener { snapshot, error in
            if let error = error {
                print("Error fetching notes: \(error)")
                return
            }
            self.notes = snapshot?.documents.compactMap { doc in
                let data = doc.data()
                let title = data["title"] as? String ?? ""
                let content = data["content"] as? String ?? ""
                return Note(id: doc.documentID, title: title, content: content)
            } ?? []
        }
    }

    func updateNote(note: Note) {
        guard let collection = notesCollection, let noteID = note.id else { return }
        let data: [String: Any] = ["title": note.title, "content": note.content]
        collection.document(noteID).setData(data) { error in
            if let error = error {
                print("Error updating note: \(error)")
            } else {
                print("Note updated successfully!")
            }
        }
    }

    func deleteNote(note: Note) {
        guard let collection = notesCollection, let noteID = note.id else { return }
        collection.document(noteID).delete { error in
            if let error = error {
                print("Error deleting note: \(error)")
            } else {
                print("Note deleted successfully!")
            }
        }
    }
}
