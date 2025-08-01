//
//  Favorites.swift
//  movies
//
//  Created by dawood on 26/12/2024.
//

import SwiftUI

struct FavoritesView: View {

    @EnvironmentObject var viewModel: MoviesViewModel
    @Binding var selectedTab: Int
    
    let columns = [
        GridItem(.flexible(), spacing: 12),
        GridItem(.flexible(), spacing: 12)
    ]
    
    var body: some View {
        NavigationView {
            ZStack {
                if viewModel.localMovies.isEmpty {
                    VStack {
                        Image(systemName: "heart")
                            .resizable()
                            .scaledToFit()
                            .frame(width: 60, height: 60)
                            .foregroundColor(Color(.secondaryLabel))
                        Text("No favorites yet")
                            .font(.title)
                            .foregroundColor(Color(.secondaryLabel))
                            .multilineTextAlignment(.center)
                        Button(action: {
                            selectedTab = 0
                        }) {
                            Text("Browse Movies")
                                .font(.headline)
                                .foregroundColor(Color(.systemBackground))
                                .padding()
                                .background(Color.primary)
                                .cornerRadius(10)
                        }
                    }
                } else {
                    MovieGrid(movies: viewModel.localMovies) { movie, _ in
                        viewModel.removeMovie(movie: movie)
                    }
                    .animation(.easeInOut, value: viewModel.localMovies)
                    .navigationTitle("Favorites")
                }
            }
        }
    }
}
