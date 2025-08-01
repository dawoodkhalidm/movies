//
//  MoviesService.swift
//  movies
//
//  Created by dawood on 27/12/2024.
//

import Foundation

protocol MoviesServiceable {
    func getMovies(searchTerm: String) async -> Result<SearchResponse, RequestError>
}

struct MoviesService: HTTPClient, MoviesServiceable {
    
    static let `shared` = MoviesService()
    
    func getMovies(searchTerm: String) async -> Result<SearchResponse, RequestError> {
        return await sendRequest(endpoint: MoviesEndpoint.getMovies(searchTerm: searchTerm), responseModel: SearchResponse.self)
    }
}
