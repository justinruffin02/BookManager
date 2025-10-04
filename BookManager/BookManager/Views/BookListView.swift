//
//  BookListView.swift
//  BookManager
//
//  Created by Justin Ruffin on 9/20/25.
//
import SwiftUI

struct BookListView: View {
    @Binding var books: [Book]
    @State private var showAddView: Bool = false
    @State var newBook = Book(title:"")
    
    // 👇 Added: read layout preference and grid columns from Settings
    @AppStorage("bookLayout") private var bookLayout: BookLayout = .list
    @AppStorage(SETTINGS_GRID_COLUMNS_KEY) private var gridColumns: Int = SETTINGS_GRID_COLUMNS_DEFAULT_VALUE
    
    private var gridLayout: [GridItem] {
        Array(repeating: GridItem(.flexible()), count: gridColumns)
    }
    
    var body: some View {
        NavigationStack {
            Group {
                if bookLayout == .list {
                    // 📋 List layout
                    List($books, id: \.self.id) { $bookItem in
                        NavigationLink(destination: BookDetailView(book: $bookItem)) {
                            BookListItemView(book: bookItem)
                        }
                    }
                } else {
                    // 🟦 Grid layout
                    ScrollView {
                        LazyVGrid(columns: gridLayout) {
                            ForEach($books, id: \.self.id) { $bookItem in
                                NavigationLink(destination: BookDetailView(book: $bookItem)) {
                                    SquareCardView(book: $bookItem)
                                }
                            }
                        }
                        .padding(.horizontal)
                    }
                }
            }
            .navigationTitle("BookManager")
            .navigationBarItems(trailing: Button("Add") {
                showAddView.toggle()
            })
            .sheet(isPresented: $showAddView) {
                if !newBook.title.isEmpty {
                    books.append(newBook)
                }
                newBook = Book(title: "")
            } content: {
                AddEditView(book: $newBook)
            }
        }
    }
}
