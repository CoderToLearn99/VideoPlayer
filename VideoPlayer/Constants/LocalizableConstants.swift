//
//  LocalisableConstants.swift
//  VideoPlayer
//
//  Created by Kaveri Patil on 14/03/26.
//

struct LocalizableConstants {
    struct Network {
        nonisolated static var invalidURL: String {
            "Network.InvalidURL".localized
        }
        nonisolated static var rateLimitExceeded: String {
            "Network.RateLimitExceeded".localized
        }
        
        nonisolated static var networkFailure: String {
            "Network.NetworkFailure".localized
        }
        nonisolated static var decodingFailure: String {
            "Network.DecodingFailure".localized
        }
        nonisolated static var unexpectedStatus: String {
            "Network.UnexpectedStatus".localized
        }
        nonisolated static var serverError: String {
            "Network.ServerError".localized
        }
        nonisolated static var requestCancelled: String {
            "Network.RequestCancelled".localized
        }
        nonisolated static var unknownError: String {
            "Network.UnknownError".localized
        }
    }
    
    struct VideoList {
        nonisolated static var title: String {
            "VideoList.Title".localized
        }
    }
}
