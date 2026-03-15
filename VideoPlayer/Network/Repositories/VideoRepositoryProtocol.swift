//
//  VideoRepositoryProtocol.swift
//  VideoPlayer
//
//  Created by Kaveri Patil on 14/03/26.
//

protocol VideoRepositoryProtocol: Sendable {
    func fetchPopularVideos(page: Int) async throws -> VideoPage
}
