//
//  FetchPopularVideosRequest.swift
//  VideoPlayer
//
//  Created by Kaveri Patil on 14/03/26.
//


import Foundation

struct FetchPopularVideosRequest: APIRequest {
    let page:    Int
    let perPage: Int

    var path:   String     { APIConstants.Endpoints.popularVideos }
    var method: HTTPMethod { .get }

    var headers: [String: String] {
        [
            APIConstants.Headers.contentType:   APIConstants.Headers.applicationJSON
        ]
    }

    var queryItems: [URLQueryItem] {
        [
            URLQueryItem(name: APIConstants.QueryKeys.page,    value: "\(page)"),
            URLQueryItem(name: APIConstants.QueryKeys.perPage, value: "\(perPage)")
        ]
    }
}
