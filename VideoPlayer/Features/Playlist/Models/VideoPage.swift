//
//  VideoPage.swift
//  VideoPlayer
//
//  Created by Kaveri Patil on 14/03/26.
//
import Foundation

struct VideoPage: Sendable {
    let page:        Int
    let hasNextPage: Bool
    let videos:      [Video]
}
