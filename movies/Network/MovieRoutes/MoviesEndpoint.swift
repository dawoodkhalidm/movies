//
//  MoviesEndpoint.swift
//  movies
//
//  Created by dawood on 27/12/2024.
//

import Foundation

enum MoviesEndpoint {
    case getMovies(searchTerm: String)
    case getMovieDetails(title: String)
}

extension MoviesEndpoint: Endpoint {
    
    var path: String {
        switch self {
        case .getMovies, .getMovieDetails:
            return ""
        }
    }

    var method: RequestMethod {
        switch self {
        case .getMovies, .getMovieDetails:
            return .get
        }
    }
    
    var body: [String: Any]? {
        return nil
    }
    
    var queryParams: [URLQueryItem]? {
        switch self {
        case .getMovies(let searchTerm):
            let parameter: [URLQueryItem] = [
                URLQueryItem(name: "apikey", value: Environment.apiKey),
                URLQueryItem(name: "s", value: searchTerm)
            ]
            return parameter
        case .getMovieDetails(let title):
            let parameter: [URLQueryItem] = [
                URLQueryItem(name: "apikey", value: Environment.apiKey),
                URLQueryItem(name: "t", value: title),
                URLQueryItem(name: "plot", value: "full")
            ]
            return parameter
        }
    }
}
