//
//  NextUpRowView.swift
//  VideoPlayer
//
//  Created by Kaveri Patil on 14/03/26.
//

import SwiftUI

struct NextUpRowView: View {

    let video:             Video
    let isCurrentlyPlaying: Bool

    var body: some View {
        HStack(spacing: 10) {
            ZStack {
                AsyncImage(url: video.thumbnailURL) { phase in
                    switch phase {
                    case .success(let img): img.resizable().scaledToFill()
                    default: Color.gray.opacity(0.25).shimmer()
                    }
                }
                .frame(width: 82, height: 58)
                .clipped()
                .clipShape(RoundedRectangle(cornerRadius: 8, style: .continuous))

                RoundedRectangle(cornerRadius: 8, style: .continuous)
                    .stroke(isCurrentlyPlaying ? Color.white : Color.clear, lineWidth: 2)

                if isCurrentlyPlaying { EqualizerView().frame(width: 24, height: 20) }
            }
            .frame(width: 82, height: 58)

            VStack(alignment: .leading, spacing: 4) {
                Text(video.author.name)
                    .font(.subheadline.weight(.semibold))
                    .foregroundStyle(.white)
                    .lineLimit(2)
                Text(video.formattedDuration)
                    .font(.caption)
                    .foregroundStyle(.white.opacity(0.5))
            }
            Spacer(minLength: 0)
        }
        .padding(.vertical, LayoutConstants
            .getPadding(for: .medium))
        .padding(.horizontal, LayoutConstants
            .getPadding(for: .small, multiplier: 2.5))
        .background(
            RoundedRectangle(cornerRadius: 12, style: .continuous)
                .fill(isCurrentlyPlaying ? Color.white.opacity(0.1) : Color.clear)
        )
        .animation(.easeInOut(duration: 0.25), value: isCurrentlyPlaying)
    }
}

// Animated equalizer bars — the "now playing" affordance
private struct EqualizerView: View {
    @State private var heights: [CGFloat] = [0.4, 0.7, 0.5]
    private let durations: [Double] = [0.55, 0.45, 0.60]

    var body: some View {
        HStack(alignment: .bottom, spacing: 3) {
            ForEach(0..<3, id: \.self) { i in
                Capsule()
                    .fill(.white.opacity(0.9))
                    .frame(width: 3, height: heights[i] * 20)
                    .onAppear {
                        withAnimation(
                            .easeInOut(duration: durations[i]).repeatForever(autoreverses: true)
                        ) { heights[i] = i % 2 == 0 ? 1.0 : 0.3 }
                    }
            }
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(Color.black.opacity(0.45))
        .clipShape(RoundedRectangle(cornerRadius: 8, style: .continuous))
    }
}
