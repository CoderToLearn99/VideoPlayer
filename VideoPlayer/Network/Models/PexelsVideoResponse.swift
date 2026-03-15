//
//  PexelsVideoResponse.swift
//  VideoPlayer
//
//  Created by Kaveri Patil on 14/03/26.
//


import Foundation

struct PexelsVideoResponse: Decodable, Sendable {
    let page:         Int
    let perPage:      Int
    let totalResults: Int
    let videos:       [PexelsVideo]
    let nextPage:     String?

    enum CodingKeys: String, CodingKey {
        case page, videos
        case perPage      = "per_page"
        case totalResults = "total_results"
        case nextPage     = "next_page"
    }
}
