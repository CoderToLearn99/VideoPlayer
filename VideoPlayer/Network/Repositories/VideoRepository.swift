//
//  VideoRepository.swift
//  VideoPlayer
//
//  Created by Kaveri Patil on 14/03/26.

struct VideoRepository: VideoRepositoryProtocol {

    private let networkClient: any NetworkClientProtocol
    private let perPage:       Int

    init(
        networkClient: any NetworkClientProtocol = LiveNetworkClient(),
        perPage: Int = APIConstants.Pagination.defaultPerPage
    ) {
        self.networkClient = networkClient
        self.perPage       = perPage
    }

    func fetchPopularVideos(page: Int) async throws -> VideoPage {
        let request: FetchPopularVideosRequest = FetchPopularVideosRequest(
            page:    page,
            perPage: perPage
        )
        let data = try await networkClient.fetchData(for: request)
        let videoResponse: PexelsVideoResponse = try decode(data)
        return VideoMapper.toDomain(videoResponse)
    }
}
