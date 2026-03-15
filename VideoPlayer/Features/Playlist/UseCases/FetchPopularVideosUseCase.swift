//
//  FetchPopularVideosUseCase.swift
//  VideoPlayer
//
//  Created by Kaveri Patil on 14/03/26.
//

import SwiftUI

struct FetchPopularVideosUseCase: Sendable {

    private let repository: any VideoRepositoryProtocol

    init(repository: any VideoRepositoryProtocol = VideoRepository()) {
        self.repository = repository
    }

    func execute(page: Int) async throws -> VideoPage {
        try await repository.fetchPopularVideos(page: page)
    }
}

