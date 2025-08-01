//
//  SearchView.swift
//  movies
//
//  Created by dawood on 26/12/2024.
//

import SwiftUI

struct HomeView: View {
    
    @EnvironmentObject var viewModel: MoviesViewModel
    
    var body: some View {
        NavigationView {
            ZStack {
                if viewModel.isLoading {
                    ProgressView("Loading...")
                        .padding()
                } else if viewModel.filteredMovies.isEmpty {
                        Text("Search a Movie or Show")
                            .font(.title)
                            .foregroundColor(Color(.secondaryLabel))
                            .multilineTextAlignment(.center)
                } else {
                    MovieGrid(movies: viewModel.filteredMovies) { movie, favorite in
                            favorite ?
                            viewModel.removeMovie(movie: movie) :
                            viewModel.saveMovie(movie: movie)
                    }
                }
            }
            .searchable(text: $viewModel.searchText, prompt: "Any movie or show")
            .onChange(of: viewModel.searchText, { _, newValue in
                if newValue.isEmpty {
                    viewModel.clearSearch()
                }
            })
            .onSubmit(of: .search, {
                viewModel.fetchMovies()
            })
            .padding(4)
            .navigationTitle("Movies & Shows")
        }
    }
}

