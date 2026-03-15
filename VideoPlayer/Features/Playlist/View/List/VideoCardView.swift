//
//  VideoCardView.swift
//  VideoPlayer
//
//  Created by Kaveri Patil on 14/03/26.
//

import SwiftUI

struct VideoCardView: View {

    let video: Video
    @State private var isPressed = false

    var body: some View {
        GeometryReader { geo in
            ZStack(alignment: .bottomLeading) {

                AsyncImage(url: video.thumbnailURL) { phase in
                    switch phase {
                    case .success(let img):
                        img.resizable().scaledToFill()
                            .transition(.opacity.animation(.easeIn(duration: 0.3)))
                    case .failure:
                        ZStack {
                            Color.gray.opacity(0.2)
                            Image(systemName: "video.slash")
                                .foregroundStyle(.white.opacity(0.4))
                        }
                    default:
                        Color.gray.opacity(0.25).shimmer()
                    }
                }
                .frame(width: geo.size.width, height: geo.size.height)
                .clipped()


                LinearGradient(
                    stops: [
                        .init(color: .clear,               location: 0.45),
                        .init(color: .black.opacity(0.75), location: 1.0)
                    ],
                    startPoint: .top,
                    endPoint: .bottom
                )

                // Metadata overlay
                VStack(alignment: .leading, spacing: 2) {
                    Text(video.formattedDuration)
                        .font(.system(size: 9, weight: .bold, design: .monospaced))
                        .foregroundStyle(.white)
                        .padding(
                            .horizontal,
                            LayoutConstants.getPadding(for: .small)
                        )
                        .padding(
                            .vertical,
                            LayoutConstants
                                .getPadding(for: .small, multiplier: 0.5)
                        )
                        .background(.black.opacity(0.45), in: Capsule())

                    Text(video.author.name)
                        .font(.system(size: 9, weight: .medium))
                        .foregroundStyle(.white.opacity(0.85))
                        .lineLimit(1)
                }
                .padding(LayoutConstants
                    .getPadding(for: .large, multiplier: 0.5))
            }
        }
        .aspectRatio(0.714, contentMode: .fit)
        .scaleEffect(isPressed ? 0.95 : 1.0)
        .animation(.spring(response: 0.25, dampingFraction: 0.65), value: isPressed)
        .onLongPressGesture(
            minimumDuration: .infinity,
            pressing: { isPressed = $0 },
            perform: {}
        )
    }
}

private struct Constants {
    let aspectRatio: CGFloat = 0.714
    let dampingFraction: CGFloat = 0.65
    let springResponse: CGFloat = 0.25
    let opacity: CGFloat = 0.45
}
