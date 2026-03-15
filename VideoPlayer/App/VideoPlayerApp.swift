//
//  VideoPlayerAppApp.swift
//  VideoPlayerApp
//
//  Created by Kaveri Patil on 14/03/26.
//

import SwiftUI

@main
struct VideoPlayerApp: App {
    var body: some Scene {
        WindowGroup {
            VideoListView()
                .preferredColorScheme(.dark)
        }
    }
}
