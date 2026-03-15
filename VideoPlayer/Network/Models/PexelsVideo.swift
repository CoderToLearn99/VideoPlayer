//
//  PexelsVideo.swift
//  VideoPlayer
//
//  Created by Kaveri Patil on 15/03/26.
//


struct PexelsVideo: Decodable, Sendable {
    let id:         Int
    let image:      String
    let duration:   Int
    let user:       PexelsUser
    let videoFiles: [VideoFile]

    enum CodingKeys: String, CodingKey {
        case id, image, duration, user
        case videoFiles = "video_files"
    }
}