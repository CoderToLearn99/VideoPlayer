//
//  VideoMapper.swift
//  VideoPlayer
//
//  Created by Kaveri Patil on 14/03/26.
//


import Foundation

enum VideoMapper {

    static func toDomain(_ videoResponse: PexelsVideoResponse) -> VideoPage {
        VideoPage(
            page:        videoResponse.page,
            hasNextPage: videoResponse.nextPage != nil,
            videos:      videoResponse.videos.map(toDomain)
        )
    }

    static func toDomain(_ video: PexelsVideo) -> Video {
        Video(
            id:           video.id,
            thumbnailURL: URL(string: video.image),
            duration:     video.duration,
            author:       toDomain(video.user),
            streamURL:    selectBestStream(from: video.videoFiles)
        )
    }

    static func toDomain(_ user: PexelsUser) -> VideoAuthor {
        VideoAuthor(id: user.id, name: user.name)
    }

    // MARK: - Stream Selection

    private static func selectBestStream(from files: [VideoFile]) -> URL? {
        let mp4s   = files.filter { $0.fileType == "video/mp4" }
        let sorted = mp4s.sorted { ($0.width ?? 0) > ($1.width ?? 0) }
        let best   = sorted.first { ($0.width ?? 0) <= 1280 } ?? sorted.first
        return best.flatMap { URL(string: $0.link) }
    }
}
