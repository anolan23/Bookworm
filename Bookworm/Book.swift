//
//  Book.swift
//  Bookworm
//
//  Created by Aaron Nolan on 7/9/24.
//

import Foundation
import SwiftData

@Model
class Book {
    var title: String = ""
    var author: String = ""
    var genreRaw: String = Genre.fantasy.rawValue
    var review: String = ""
    var rating: Int = 3
    
    var progress: ReadingProgress?
    
    var genre: Genre {
        get { Genre(rawValue: genreRaw) ?? Genre.fantasy }
        set { genreRaw = newValue.rawValue }
    }
    
    init(title: String, author: String, genre: Genre, review: String, rating: Int, progress: ReadingProgress? = nil) {
        self.title = title
        self.author = author
        self.genre = genre
        self.review = review
        self.rating = rating
        self.progress = progress
    }
    
}

struct ReadingProgress: Codable {
    var currentPage: Int
    var totalPages: Int
    var isFinished: Bool
    
    var percentComplete: Double {
        guard totalPages > 0 else { return 0 }
        return Double(currentPage) / Double(totalPages) * 100
    }
}

enum Genre: String, Codable, CaseIterable {
    case fantasy
    case scienceFiction
    case mystery
    case romance
    
    var displayName: String {
        switch self {
        case .fantasy:
            return "Fantasy"
        case .scienceFiction:
            return "Science Fiction"
        case .mystery:
            return "Mystery"
        case .romance:
            return "Romance"
        }
    }
}
