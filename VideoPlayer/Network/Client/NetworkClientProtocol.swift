//
//  NetworkClientProtocol.swift
//  VideoPlayer
//
//  Created by Kaveri Patil on 14/03/26.
//


import Foundation

protocol NetworkClientProtocol: Sendable {
    func fetchData(for request: some APIRequest) async throws -> Data
}

actor LiveNetworkClient: NetworkClientProtocol {

    private let baseURL: String

    private lazy var session: URLSession = {
        let config = URLSessionConfiguration.default
        config.timeoutIntervalForRequest = 15
        config.urlCache = URLCache(
            memoryCapacity: 20_000_000,
            diskCapacity: 100_000_000
        )
        return URLSession(configuration: config)
    }()

    init(baseURL: String = APIConstants.baseURL) {
        self.baseURL = baseURL
    }

    func fetchData(for request: some APIRequest) async throws -> Data {
        let urlRequest = try await request.buildURLRequest(baseURL: baseURL)

        let data: Data
        let response: URLResponse

        do {
            (data, response) = try await session.data(for: urlRequest)
        } catch {
            throw APIError.networkFailure(error)
        }

        if let http = response as? HTTPURLResponse {
            switch http.statusCode {
            case 200:  break
            case 429:  throw APIError.rateLimitExceeded
            default:   throw APIError.unexpectedStatus(http.statusCode)
            }
        }

        return data
    }
}
