
import SwiftUI

struct FavoritesView: View {
    @AppStorage(SETTINGS_GRID_COLUMNS_KEY) var gridColumns: Int = SETTINGS_GRID_COLUMNS_DEFAULT_VALUE
    
    @Binding var books: [Book]
    @State private var isFilteringSheetPresented: Bool = false
    @State private var selectedGenre: Genre?
    @State private var selectedStatus: ReadingStatus?
    
    private var gridLayout: [GridItem] {
        Array(repeating: GridItem(.flexible(), spacing: 16), count: gridColumns)
    }
    
    private var favoriteBooks: [Binding<Book>] {
        $books.filter {
            $0.wrappedValue.isFavorite
            && (selectedGenre == nil || $0.wrappedValue.genre == selectedGenre)
            && (selectedStatus == nil || $0.wrappedValue.status == selectedStatus)
        }
    }
    
    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: 12) {
                    
                    // 📌 Active filters as "chips"
                    if selectedGenre != nil || selectedStatus != nil {
                        HStack(spacing: 8) {
                            if let genre = selectedGenre {
                                filterChip(label: genre.rawValue, color: .blue)
                            }
                            if let status = selectedStatus {
                                filterChip(label: status.rawValue, color: .green)
                            }
                        }
                        .padding(.horizontal)
                    }
                    
                    // 📚 Favorite books grid
                    LazyVGrid(columns: gridLayout, spacing: 20) {
                        ForEach(favoriteBooks, id: \.wrappedValue.id) { book in
                            NavigationLink(destination: BookDetailView(book: book)) {
                                SquareCardView(book: book)
                                    .padding(4)
                                    .background(
                                        RoundedRectangle(cornerRadius: 16)
                                            .fill(Color(.systemBackground))
                                            .shadow(color: .black.opacity(0.1), radius: 4, x: 0, y: 2)
                                    )
                            }
                        }
                    }
                    .padding(.horizontal)
                }
                .padding(.top)
            }
            .navigationTitle("My Favorites ❤️")
            .toolbar {
                ToolbarItem(placement: .navigationBarLeading) {
                    Button(action: { isFilteringSheetPresented = true }) {
                        Image(systemName: "line.horizontal.3.decrease.circle.fill")
                            .imageScale(.large)
                    }
                    .accessibilityLabel("Open filter options")
                }
            }
            .sheet(isPresented: $isFilteringSheetPresented) {
                FilterView(selectedGenre: $selectedGenre, selectedStatus: $selectedStatus)
            }
        }
    }
    
    // MARK: - Filter Chip View
    @ViewBuilder
    private func filterChip(label: String, color: Color) -> some View {
        Text(label)
            .font(.caption)
            .padding(.horizontal, 10)
            .padding(.vertical, 6)
            .background(color.opacity(0.15))
            .foregroundColor(color)
            .clipShape(Capsule())
    }
}
