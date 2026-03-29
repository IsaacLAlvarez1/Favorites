//
//  BookRowView.swift
//  Favorites_Completed
//
//  Created by Isaac L. Alvarez on 3/28/26.
//
import SwiftUI
struct BookRowView: View {
    let book: BookModel
    @EnvironmentObject private var favorites: FavoritesViewModel
    var body: some View {
        HStack {
            Text(book.bookTitle)
                .font(.system(size: 20))
            Text(book.bookAuthor)
                .font(.system(size: 10))
            Spacer()
            Button(action: {
                favorites.toggleFavoriteBook(book: book)
            }) {
                Image(systemName: book.isFavorite ? "heart.fill" : "heart")
                    .foregroundStyle(book.isFavorite ? .red : .gray)
            }
        }
        .padding(.vertical, 4)
    }
}
#Preview {
    BookRowView(book: BookModel(id : 1, bookTitle: "To Kill a Mockingbird", bookAuthor: "Harper Lee"))
        .environmentObject(FavoritesViewModel())
}
