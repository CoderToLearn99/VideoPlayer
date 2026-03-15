//
//  APIError.swift
//  VideoPlayer
//
//  Created by Kaveri Patil on 14/03/26.
//

import Foundation

enum APIError: LocalizedError {
    case invalidURL
    case rateLimitExceeded
    case networkFailure (Error)
    case decodingFailure (Error)
    case unexpectedStatus (Int)
    
    var errorDescription: String? {
        switch self {
            case .invalidURL:
                LocalizableConstants.Network.invalidURL
            case .rateLimitExceeded:
                LocalizableConstants.Network.rateLimitExceeded
            case .networkFailure (let error):
                "\(LocalizableConstants.Network.networkFailure): \(error.localizedDescription)"
            case .decodingFailure:
                LocalizableConstants.Network.decodingFailure
            case .unexpectedStatus(let code):
                "\(LocalizableConstants.Network.unexpectedStatus) (HTTP \(code))."
        }
    }
}
