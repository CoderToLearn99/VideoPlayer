//
//  ReelCardView.swift
//  VideoPlayer
//
//  Created by Kaveri Patil on 14/03/26.
//

import SwiftUI
import AVKit

struct ReelCardView: View {

    let video:    Video
    let isActive: Bool
    let onNext:   () -> Void

    @State private var vm           = VideoPlayerViewModel()
    @State private var isDragging   = false
    @State private var scrubProgress: Double = 0

    var body: some View {
        ZStack {
            Color.black.ignoresSafeArea()

            if let player = vm.player {
                AVPlayerLayerView(player: player).ignoresSafeArea()
            }

            if vm.isBuffering && vm.player != nil {
                ProgressView().tint(.white.opacity(0.85)).scaleEffect(1.4)
            }

            Color.clear
                .contentShape(Rectangle())
                .onTapGesture { vm.bringUpControls() }

            if vm.showControls {
                rightRail.transition(.opacity)
            }

            bottomStrip
        }
        .animation(.easeInOut(duration: 0.22), value: vm.showControls)
        .onAppear {
            // Wire the callback BEFORE starting the player so
            // the observer is in place from the very first frame.
            vm.onVideoEnd = onNext
            vm.setupPlayer(for: video, autoPlay: isActive)
        }
        .onDisappear {
            vm.tearDownPlayer()
        }
        .onChange(of: isActive) { _, active in
            if active {
                vm.player?.play()
                vm.isPlaying = true
                vm.bringUpControls()
            } else {
                vm.player?.pause()
                vm.isPlaying = false
            }
        }
    }

    // MARK: - Right Rail

    private var rightRail: some View {
        ZStack(alignment: .bottomTrailing) {
            LinearGradient(
                stops: [
                    .init(color: .clear,               location: 0.5),
                    .init(color: .black.opacity(0.4),  location: 1.0)
                ],
                startPoint: .top,
                endPoint: .bottom
            )
            .ignoresSafeArea()
            .allowsHitTesting(false)

            VStack(spacing: 20) {
                CircleActionButton(
                    icon: vm.isMuted ? "speaker.slash.fill" : "speaker.wave.2.fill"
                ) { vm.toggleMute() }

                CircleActionButton(
                    icon: vm.isPlaying ? "pause.fill" : "play.fill",
                    size: 52
                ) { vm.togglePlayPause() }

                CircleActionButton(icon: "forward.end.fill") {
                    UIImpactFeedbackGenerator(style: .medium).impactOccurred()
                    onNext()
                }
            }
            .padding(.trailing, LayoutConstants
                .getPadding(for: .medium, multiplier: 2.0))
            .padding(.bottom, LayoutConstants
                .getPadding(for: .extraLarge, multiplier: 2.2))
        }
    }

    // MARK: - Bottom Strip

    private var bottomStrip: some View {
        VStack(alignment: .leading, spacing: 0) {
            Spacer()
            ZStack(alignment: .bottom) {
                LinearGradient(
                    colors: [.clear, .black.opacity(0.85)],
                    startPoint: .top,
                    endPoint: .bottom
                )
                .frame(height: 160)
                .allowsHitTesting(false)

                VStack(alignment: .leading, spacing: 5) {
                    Text(video.author.name)
                        .font(.subheadline.weight(.bold))
                        .foregroundStyle(.white)

                    HStack(spacing: 6) {
                        Image(systemName: "video.fill").font(.caption2)
                        Text(video.formattedDuration).font(.caption)
                        Text("· Pexels").font(.caption)
                            .foregroundStyle(.white.opacity(0.55))
                    }
                    .foregroundStyle(.white.opacity(0.85))

                    VideoScrubber(
                        computedProgress: vm.duration > 0
                            ? min(vm.currentTime / vm.duration, 1.0) : 0,
                        isDragging:   $isDragging,
                        scrubProgress: $scrubProgress
                    ) { vm.seek(to: $0) }
                    .padding(.top, LayoutConstants
                        .getPadding(for: .large, multiplier: 0.5))
                    .padding(.bottom, LayoutConstants
                        .getPadding(for: .small, multiplier: 2.5))
                }
                .padding(.horizontal, LayoutConstants
                    .getPadding(for: .medium, multiplier: 2.0))
                .padding(.bottom, LayoutConstants
                    .getPadding(for: .medium, multiplier: 3.5))
            }
        }
        .ignoresSafeArea(edges: .bottom)
    }
}

// MARK: - Reusable Circle Button

private struct CircleActionButton: View {
    let icon:   String
    var size:   CGFloat = 44
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            Image(systemName: icon)
                .font(.system(size: size * 0.40, weight: .semibold))
                .foregroundStyle(.white)
                .frame(width: size, height: size)
                .background(.black.opacity(0.45), in: Circle())
        }
    }
}
