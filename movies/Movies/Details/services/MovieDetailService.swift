//
//  MovieDetailService.swift
//  movies
//
//  Created by dawood on 28/12/2024.
//

import Foundation

protocol MoviesDetailServiceable {
    func getMovieDetails(title: String) async -> Result<MovieDetails, RequestError>
}

struct MoviesDetailService: HTTPClient, MoviesDetailServiceable {
    
    static let `shared` = MoviesDetailService()
    
    func getMovieDetails(title: String) async -> Result<MovieDetails, RequestError> {
        return await sendRequest(endpoint: MoviesEndpoint.getMovieDetails(title: title), responseModel: MovieDetails.self)
    }
}
