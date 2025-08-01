//
//  MoviesViewModel.swift
//  movies
//
//  Created by dawood on 26/12/2024.
//

import Foundation

@MainActor
class MoviesViewModel: ObservableObject {
    
    @Published var searchText: String = ""
    @Published var filteredMovies: [Movies] = []
    @Published var localMovies: [Movies] = []
    @Published var isLoading: Bool = false
    
    let persistanceManager = MoviePersistence.shared
    let service: MoviesServiceable = MoviesService.shared
    
    init() {
        fetchLocalMovies()
    }
    
    func fetchMovies() {
        isLoading = true
        Task(priority: .background) {
            let result = await service.getMovies(searchTerm: searchText)
            self.isLoading = false
            switch result {
            case .success(let data):
                self.filteredMovies = data.search ?? []
                self.checkAlreadyFavorites()
            case .failure(_):
                self.filteredMovies = []
            }
        }
    }
    
    func fetchLocalMovies() {
        localMovies = persistanceManager.fetchItems()
    }
    
    func saveMovie(movie: Movies?) {
        if let movie {
            persistanceManager.saveMovie(movie: movie)
            fetchLocalMovies()
            addFavorite(movieId: movie.id)
        }
    }
    
    func removeMovie(movie: Movies?) {
        if let movie {
            localMovies.removeAll(where: {$0.id == movie.id})
            persistanceManager.removeMovie(movie: movie)
            addFavorite(movieId: movie.id)
        }
    }
    
    func addFavorite(movieId: String?) {
        if let movieId, let index = filteredMovies.firstIndex(where: {$0.id == movieId}) {
            var movie = filteredMovies[index]
            movie.isFavorite = localMovies.contains(where: {$0.id == movieId})
            filteredMovies[index] = movie
        }
    }
    
    func checkAlreadyFavorites() {
        filteredMovies.enumerated().forEach { (index, movie) in
            var movie = movie
            movie.isFavorite = localMovies.contains(where: {$0.id == movie.id})
            filteredMovies[index] = movie
        }
    }
    
    func clearSearch() {
        filteredMovies.removeAll()
    }
}

