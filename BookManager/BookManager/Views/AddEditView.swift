
import SwiftUI
import SwiftData

struct AddEditView: View {
    
    @Binding var book: Book
    @State private var workingBook: Book
    @Environment(\.dismiss) private var dismiss
    @Environment(\.modelContext) private var modelContext
    @State private var cover: UIImage? = nil
    
    init(book: Binding<Book>) {
        self._book = book
        self._workingBook = State(initialValue: book.wrappedValue)
        
        if let imageData = book.wrappedValue.imageData {
            _cover = State(initialValue: UIImage(data: imageData))
        }
    }
    
    var body: some View {
        NavigationView {
            ZStack {
                LinearGradient(
                    gradient: Gradient(colors: [.gray.opacity(0.1), .gray.opacity(0.3)]),
                    startPoint: .top,
                    endPoint: .bottom
                )
                .ignoresSafeArea()
                
                Form {
                    Section(header: Text("Book Cover")) {
                        ImageField(image: $cover)
                    }
                    
                    Section(header: Text("Book Details")) {
                        TextField("Title of the book", text: $workingBook.title)
                        TextField("Author", text: $workingBook.author)
                        
                        Picker("Genre", selection: $workingBook.genre) {
                            ForEach(Genre.allCases, id: \.self) { genre in
                                Text(genre.rawValue).tag(genre)
                            }
                        }
                        
                        Picker("Status", selection: $workingBook.status) {
                            ForEach(ReadingStatus.allCases, id: \.self) { status in
                                Text(status.rawValue).tag(status)
                            }
                        }
                        
                        TextEditor(text: $workingBook.description)
                            .frame(height: 100)
                    }
                    
                    Section(header: Text("My Review")) {
                        StarRatingView(rating: $workingBook.rating)
                        TextEditor(text: $workingBook.review)
                            .frame(height: 150)
                    }
                }
            }
            .navigationTitle(workingBook.title.isEmpty ? "Add Book" : "Edit Book")
            .toolbar {
                ToolbarItem(placement: .confirmationAction) {
                    Button("Save") {
                        // Save cover image into book’s imageData
                        if let cover = cover {
                            workingBook.imageData = cover.jpegData(compressionQuality: 0.8)
                        }
                        
                        // Update binding
                        book = workingBook
                        
                        // Save to SwiftData
                        do {
                            try modelContext.save()
                        } catch {
                            print("Failed to save book: \(error)")
                        }
                        
                        dismiss()
                    }
                    .disabled(workingBook.title.isEmpty)
                }
                
                ToolbarItem(placement: .cancellationAction) {
                    Button("Cancel") {
                        dismiss()
                    }
                }
            }
        }
    }
}
