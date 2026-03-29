//
// FavoritesView.swift : Favorites
//
// Copyright © 2025 Auburn University.
// All Rights Reserved.
import SwiftUI
struct FavoritesView: View {
    @EnvironmentObject var favorites: FavoritesViewModel
    var body: some View {
        List {
            Section(header: Text("Cities")) {
                ForEach(favorites.cities.filter { $0.isFavorite }) { city in
                    HStack {
                        Text(city.cityName)
                        Spacer()
                        Button(action: {
                            favorites.toggleFavoriteCity(city: city)
                        }) {
                            Image(systemName: "heart.fill").foregroundStyle(.red)
                        }
                    }
                }
            }
            Section(header: Text("Hobbies")) {
                ForEach(favorites.hobbies.filter { $0.isFavorite }) { hobby in
                    HStack {
                        Text(hobby.hobbyName)
                        Spacer()
                        Button(action: {
                            favorites.toggleFavoriteHobby(hobby: hobby)
                        }) {
                            Image(systemName: "heart.fill").foregroundStyle(.red)
                        }
                    }
                }
            }
            Section(header: Text("Books")) {
                ForEach(favorites.books.filter { $0.isFavorite }) { book in
                    HStack {
                        Text(book.bookTitle)
                        Spacer()
                        Button(action: {
                            favorites.toggleFavoriteBook(book: book)
                        }) {
                            Image(systemName: "heart.fill").foregroundStyle(.red)
                        }
                    }
                }
            }
        }
    }
}
#Preview {
    FavoritesView()
        .environmentObject(FavoritesViewModel())
}
