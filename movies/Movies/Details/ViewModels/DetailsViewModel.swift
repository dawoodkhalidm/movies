//
//  DetailsViewModel.swift
//  movies
//
//  Created by dawood on 28/12/2024.
//

import Foundation

@MainActor
class DetailsViewModel: ObservableObject {
    
    @Published var movieDetail: MovieDetails?
    @Published var isLoading: Bool = false
    
    let service: MoviesDetailServiceable = MoviesDetailService.shared
    
    func fetchMovieDetails(title: String) {
        isLoading = true
        Task(priority: .background) {
            let result = await service.getMovieDetails(title: title)
            self.isLoading = false
            switch result {
            case .success(let data):
                self.movieDetail = data
            case .failure(_):
                self.movieDetail = nil
            }
        }
    }
}
