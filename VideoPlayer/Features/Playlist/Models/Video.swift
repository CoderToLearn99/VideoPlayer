//
//  Video.swift
//  VideoPlayer
//
//  Created by Kaveri Patil on 14/03/26.
//

import Foundation

struct Video: Identifiable, Hashable, Sendable {
    let id: Int
    let thumbnailURL: URL?
    let duration: Int
    let author: VideoAuthor
    let streamURL: URL?

    var formattedDuration: String {
        String(format: "%d:%02d", duration / 60, duration % 60)
    }

    static func == (lhs: Video, rhs: Video) -> Bool { lhs.id == rhs.id }
    func hash(into hasher: inout Hasher) { hasher.combine(id) }
}


