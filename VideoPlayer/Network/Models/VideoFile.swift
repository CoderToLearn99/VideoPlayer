//
//  VideoFile.swift
//  VideoPlayer
//
//  Created by Kaveri Patil on 15/03/26.
//


struct VideoFile: Decodable, Sendable {
    let id:       Int
    let quality:  String
    let fileType: String
    let width:    Int?
    let height:   Int?
    let link:     String

    enum CodingKeys: String, CodingKey {
        case id, quality, width, height, link
        case fileType = "file_type"
    }
}
