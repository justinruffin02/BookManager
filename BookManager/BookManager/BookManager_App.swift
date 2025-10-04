//
//  BookManager_App.swift
//  BookManager
//
//  Created by Justin Ruffin on 9/11/25.
//

import SwiftUI
import SwiftData

@main
struct BookManager_App: App {
    let modelContainer: ModelContainer

    var body: some Scene {
        WindowGroup {
            ContentView()
                .modelContainer(modelContainer)
        }
        
    }
    init() {
        do {
            modelContainer = try ModelContainer(for:UploadedImage.self)
        } catch {
            fatalError("Failed to load model container")
        }
    }
}
