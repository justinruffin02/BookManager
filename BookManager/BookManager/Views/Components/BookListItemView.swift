import SwiftUI

struct BookListItemView: View {
    let book: Book
    
    var body: some View {
        HStack {
            // Book cover image
            if let imageData = book.imageData,
               let uiImage = UIImage(data: imageData) {
                Image(uiImage: uiImage)
                    .resizable()
                    .scaledToFit()
                    .frame(width: 50, height: 50)
                    .cornerRadius(6)
            } else {
                Image("defaultBook") // Make sure "defaultBook" is in your Assets
                    .resizable()
                    .scaledToFit()
                    .frame(width: 50, height: 50)
                    .cornerRadius(6)
            }
            
            // Book details
            VStack(alignment: .leading) {
                Text(book.title)
                    .font(.headline)
                
                Text(book.description)
                    .font(.system(size: 12))
                    .foregroundColor(.secondary)
                    .padding(.top, 4)
            }
            .padding(.leading, 8)
        }
        .padding(.vertical, 8)
    }
}
