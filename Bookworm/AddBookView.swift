//
//  AddBookView.swift
//  Bookworm
//
//  Created by Aaron Nolan on 7/9/24.
//

import SwiftUI

struct AddBookView: View {
    @Environment(\.modelContext) var modelContext
    @Environment(\.dismiss) var dismiss
    
    @State private var title: String = ""
    @State private var author: String = ""
    @State private var rating: Int = 3
    @State private var genre: Genre = .fantasy
    @State private var review: String = ""
    @State private var currentPage: Int = 0
    @State private var totalPages: Int = 0
    @State private var isFinished: Bool = false
    
    var body: some View {
        NavigationStack {
            Form {
                Section {
                    TextField("Name of book", text: $title)
                    TextField("Author's name", text: $author)
                    
                    Picker("Genre", selection: $genre) {
                        ForEach(Genre.allCases, id: \.self) {
                            Text($0.displayName)
                        }
                    }
                }
                
                Section("Reading Progress") {
                    Stepper("Current Page: \(currentPage)", value: $currentPage, in: 0...max(totalPages, 0))
                    
                    Stepper("Total Pages: \(totalPages)", value: $totalPages, in: 0...9999)
                    
                    Toggle("Finished Reading", isOn: $isFinished)
                }
                
                Section("Write a review") {
                    TextEditor(text: $review)
                    RatingView(rating: $rating)
                }
                
                Section {
                    Button("Save") {
                        let newBook = Book(title: title, author: author, genre: genre, review: review, rating: rating, progress: .init(currentPage: currentPage, totalPages: totalPages, isFinished: isFinished))
                        modelContext.insert(newBook)
                        dismiss()
                    }
                }
            }
            .navigationTitle("Add Book")
        }
    }
}

#Preview {
    AddBookView()
}
