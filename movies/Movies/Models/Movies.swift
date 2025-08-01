//
//  Movies.swift
//  movies
//
//  Created by dawood on 25/12/2024.
//

import Foundation

struct SearchResponse: Codable {
    let search: [Movies]?
    let totalResults, response: String?

    enum CodingKeys: String, CodingKey {
        case search = "Search"
        case totalResults
        case response = "Response"
    }
}

struct Movies: Identifiable, Codable, Hashable {
    let id: String?
    let title, year: String?
    let type: ContentType?
    let poster: String?
    var isFavorite: Bool = false

    enum CodingKeys: String, CodingKey {
        case title = "Title"
        case year = "Year"
        case id = "imdbID"
        case type = "Type"
        case poster = "Poster"
    }
}

enum ContentType: String, Codable {
    case game = "game"
    case movie = "movie"
    case series = "series"
}
