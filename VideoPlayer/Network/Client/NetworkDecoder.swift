//
//  NetworkDecoder.swift
//  VideoPlayer
//
//  Created by Kaveri Patil on 14/03/26.
//
import Foundation

nonisolated func decode<T: Decodable>(_ data: Data) throws -> T {
    do {
        return try JSONDecoder().decode(T.self, from: data)
    } catch {
        throw APIError.decodingFailure(error)
    }
}
