//
//  APIConstants.swift
//  VideoPlayer
//
//  Created by Kaveri Patil on 14/03/26.
//

import Foundation

enum APIConstants {

    static let baseURL = EnvironmentConfiguration.baseURL.key.valueFromInfoPlist

    enum Endpoints {
        static let popularVideos = "/videos/popular"
    }

    enum Headers {
        static let authorization  = "Authorization"
        static let contentType    = "Content-Type"
        static let applicationJSON = "application/json"
    }

    enum QueryKeys {
        static let page    = "page"
        static let perPage = "per_page"
    }

    enum Pagination {
        static let defaultPerPage = 15
    }
}
