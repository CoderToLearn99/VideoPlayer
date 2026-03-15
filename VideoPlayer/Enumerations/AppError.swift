//
//  AppError.swift
//  VideoPlayer
//
//  Created by Kaveri Patil on 14/03/26.
//


import Foundation

enum AppError: LocalizedError, Equatable, Sendable {
    case networkUnavailable
    case rateLimitExceeded
    case serverError(Int)
    case decodingFailed
    case cancelled
    case unknown(String)

    var errorDescription: String? {
        switch self {
        case .networkUnavailable:
                LocalizableConstants.Network.networkFailure
        case .rateLimitExceeded:
                LocalizableConstants.Network.rateLimitExceeded
        case .serverError(let code):
                LocalizableConstants.Network.serverError + "(HTTP \(code))"
        case .decodingFailed:
                LocalizableConstants.Network.decodingFailure
        case .cancelled:
                LocalizableConstants.Network.requestCancelled
        case .unknown(let message):
                LocalizableConstants.Network.unknownError + message
        }
    }

    static func from(_ error: Error) -> AppError {

        if error is CancellationError { return .cancelled }

        if let apiError = error as? APIError {
            switch apiError {
            case .rateLimitExceeded:        return .rateLimitExceeded
            case .unexpectedStatus(let c):  return .serverError(c)
            case .decodingFailure:          return .decodingFailed
            case .networkFailure:           return .networkUnavailable
            case .invalidURL:               return .unknown("Invalid URL.")
            }
        }

        return .unknown(error.localizedDescription)
    }
}
