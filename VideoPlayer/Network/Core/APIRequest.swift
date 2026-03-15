//
//  APIRequest.swift
//  VideoPlayer
//
//  Created by Kaveri Patil on 14/03/26.
//


import Foundation

protocol APIRequest: Sendable {
    var path:       String           { get }
    var method:     HTTPMethod       { get }
    var headers:    [String: String] { get }
    var queryItems: [URLQueryItem]   { get }
}

extension APIRequest {
    func buildURLRequest(baseURL: String) throws -> URLRequest {
        guard var components = URLComponents(string: baseURL + path) else {
            throw APIError.invalidURL
        }

        if !queryItems.isEmpty {
            components.queryItems = queryItems
        }

        guard let url = components.url else {
            throw APIError.invalidURL
        }

        var request        = URLRequest(url: url)
        request.httpMethod = method.rawValue
        headers.forEach { request.setValue($1, forHTTPHeaderField: $0) }
        return request
    }
}
