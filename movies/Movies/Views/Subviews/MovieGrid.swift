//
//  MovieGrid.swift
//  movies
//
//  Created by dawood on 29/12/2024.
//

import SwiftUI

struct MovieGrid: View {
    let movies: [Movies]
    let favoriteAction: (Movies, Bool) -> Void

    let columns = [
        GridItem(.flexible(), spacing: 12),
        GridItem(.flexible(), spacing: 12)
    ]
    
    var body: some View {
        ScrollView {
            LazyVGrid(columns: columns, alignment: .center, spacing: 12) {
                ForEach(movies, id: \.id) { item in
                    NavigationLink(destination: MovieDetailsView(movie: item)) {
                        MovieCell(movie: item) { isFavorite in
                            favoriteAction(item, isFavorite)
                        }
                    }
                    .buttonStyle(.plain)
                }
            }
            .padding()
            .listStyle(.plain)
        }
    }
}
