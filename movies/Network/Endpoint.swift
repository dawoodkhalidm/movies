//
//  Endpoint.swift
//  movies
//
//  Created by dawood on 27/12/2024.
//


import Foundation

protocol Endpoint {
    var scheme: String { get }
    var host: String { get }
    var path: String { get }
    var method: RequestMethod { get }
    var header: [String: String]? { get }
    var body: [String: Any]? { get }
    var queryParams: [URLQueryItem]? { get }
}

extension Endpoint {
    var scheme: String {
        return "https"
    }

    var host: String {
        return Environment.baseURL
    }
    
    var header: [String: String]? {
        let header = [
            "Accept": "application/json",
            "Content-Type": "application/json"
        ]
        return header
    }
}
