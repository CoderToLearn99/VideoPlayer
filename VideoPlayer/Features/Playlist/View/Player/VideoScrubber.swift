//
//  VideoScrubber.swift
//  VideoPlayer
//
//  Created by Kaveri Patil on 14/03/26.
//


import SwiftUI

struct VideoScrubber: View {

    let computedProgress: Double
    @Binding var isDragging:    Bool
    @Binding var scrubProgress: Double
    let onSeek: (Double) -> Void

    private var displayProgress: Double {
        isDragging ? scrubProgress : computedProgress
    }

    var body: some View {
        GeometryReader { geo in
            let width  = geo.size.width
            let filled = max(0, min(width * displayProgress, width))

            ZStack(alignment: .leading) {
                Capsule()
                    .fill(.white.opacity(0.3))
                    .frame(height: isDragging ? 5 : 3)

                Capsule()
                    .fill(.white)
                    .frame(width: filled, height: isDragging ? 5 : 3)

                if isDragging {
                    Circle()
                        .fill(.white)
                        .frame(width: 14, height: 14)
                        .shadow(color: .black.opacity(0.3), radius: 3)
                        .offset(x: max(0, filled - 7))
                        .transition(.scale.combined(with: .opacity))
                }
            }
            .frame(maxHeight: .infinity)
            .contentShape(Rectangle())
            .gesture(
                DragGesture(minimumDistance: 0)
                    .onChanged { value in
                        if !isDragging {
                            withAnimation(.spring(response: 0.2)) { isDragging = true }
                        }
                        scrubProgress = min(max(value.location.x / width, 0), 1)
                    }
                    .onEnded { value in
                        onSeek(min(max(value.location.x / width, 0), 1))
                        withAnimation(.spring(response: 0.2)) { isDragging = false }
                    }
            )
        }
        .frame(height: 20)
        .animation(.spring(response: 0.25, dampingFraction: 0.7), value: isDragging)
    }
}
