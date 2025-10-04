import SwiftUI

struct BookDetailView: View {
    
    @Binding var book: Book
    @State private var showEditView: Bool = false
    
    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: 16) {
                    
                    // --- Book Header (Image + Title + Author) ---
                    HStack(spacing: 16) {
                        if let imageData = book.imageData,
                           let uiImage = UIImage(data: imageData) {
                            Image(uiImage: uiImage)
                                .resizable()
                                .scaledToFit()
                                .frame(width: 80, height: 80)
                                .cornerRadius(8)
                        } else {
                            Image("defaultBook") // fallback image in Assets
                                .resizable()
                                .scaledToFit()
                                .frame(width: 80, height: 80)
                                .cornerRadius(8)
                        }
                        
                        VStack(alignment: .leading) {
                            Text(book.title)
                                .font(.title.bold())
                            if !book.author.isEmpty {
                                Text("by \(book.author)")
                                    .font(.headline)
                                    .foregroundColor(.secondary)
                            }
                        }
                        Spacer()
                    }
                    
                    // --- Genre / Status / Favorite ---
                    HStack {
                        if book.genre != .unknown {
                            CustomCapsule(text: book.genre.rawValue)
                        }
                        if book.status != .unknown {
                            CustomCapsule(text: book.status.rawValue, color: .secondary)
                        }
                        Spacer()
                        FavoriteToggle(isFavorite: $book.isFavorite)
                    }
                    
                    // --- Description ---
                    if !book.description.isEmpty {
                        Text(book.description)
                            .padding(.top, 4)
                    }
                    
                    // --- Rating ---
                    if book.rating == 0 {
                        Text("No rating yet")
                            .foregroundColor(.secondary)
                    } else {
                        Text("Rating: \(book.rating) \(book.rating == 1 ? "star" : "stars")")
                            .font(.subheadline)
                    }
                    
                    // --- Review ---
                    if !book.review.isEmpty {
                        Text(book.review)
                            .padding(.top, 8)
                    }
                }
                .padding()
            }
            .navigationTitle(book.title)
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button("Edit") {
                        showEditView.toggle()
                    }
                }
            }
            .sheet(isPresented: $showEditView) {
                AddEditView(book: $book)
            }
        }
    }
}
