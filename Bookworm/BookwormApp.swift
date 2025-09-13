//
//  BookwormApp.swift
//  Bookworm
//
//  Created by Aaron Nolan on 7/8/24.
//
import SwiftData
import SwiftUI

@main
struct BookwormApp: App {
    
    let modelContainer: ModelContainer
    
    init() {
        let schema = Schema([Book.self])
        do {
            modelContainer =  try ModelContainer(for: schema)
        } catch let error {
            fatalError("Cannot set up modelContainer: \(error.localizedDescription)")
        }
    }
    
    var body: some Scene {
        WindowGroup {
            ContentView()
        }
        .modelContainer(modelContainer)
    }
}
