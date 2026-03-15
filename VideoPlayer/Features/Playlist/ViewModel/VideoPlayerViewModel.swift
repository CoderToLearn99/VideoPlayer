//
//  VideoPlayerViewModel.swift
//  VideoPlayer
//
//  Created by Kaveri Patil on 14/03/26.
//

import AVKit
import SwiftUI


@Observable @MainActor
final class VideoPlayerViewModel {

    // MARK: - Player State

    private(set) var player: AVPlayer?
    var isPlaying = false
    var isMuted = false
    var currentTime: Double = 0
    var duration: Double = 1
    var isBuffering = false
    var showControls = true

    var onVideoEnd: (() -> Void)?

    private var playerItem: AVPlayerItem?
    private var timeObserver: Any?
    private var endObserver: NSObjectProtocol?
    private var controlsTask: Task<Void, Never>?

    func setupPlayer(for video: Video, autoPlay: Bool = true) {
        tearDownPlayer()
        configureAudioSession()

        guard let url = video.streamURL else { return }

        let item = AVPlayerItem(url: url)
        playerItem = item
        let newPlayer = AVPlayer(playerItem: item)
        newPlayer.isMuted = isMuted
        player = newPlayer

        // Periodic observer — drives the scrubber at 4Hz
        let interval = CMTime(seconds: 0.25, preferredTimescale: 600)
        timeObserver = newPlayer.addPeriodicTimeObserver(
            forInterval: interval,
            queue: .main
        ) { [weak self] time in
            guard let self else { return }
            self.currentTime = time.seconds
            self.isBuffering = !(self.playerItem?.isPlaybackLikelyToKeepUp ?? true)
            if let d = self.playerItem?.duration,
               d.isValid, !d.isIndefinite, d.seconds > 0 {
                self.duration = d.seconds
            }
        }

        endObserver = NotificationCenter.default.addObserver(
            forName: .AVPlayerItemDidPlayToEndTime,
            object: item,
            queue: .main
        ) { [weak self] _ in
            Task { @MainActor [weak self] in self?.onVideoEnd?() }
        }

        isBuffering = true
        if autoPlay { newPlayer.play(); isPlaying = true }
        scheduleControlsAutohide()
    }

    private func configureAudioSession() {
        do {
            try AVAudioSession.sharedInstance().setCategory(
                .playback,
                mode: .moviePlayback,
                options: []
            )
            try AVAudioSession.sharedInstance().setActive(true)
        } catch {
            print("[AudioSession] \(error.localizedDescription)")
        }
    }

    func togglePlayPause() {
        guard let player else { return }
        isPlaying ? player.pause() : player.play()
        isPlaying.toggle()
        UIImpactFeedbackGenerator(style: .light).impactOccurred()
        bringUpControls()
    }

    func seek(to progress: Double) {
        guard let player, duration > 0 else { return }
        let target = CMTime(seconds: progress * duration, preferredTimescale: 600)
        player.seek(to: target, toleranceBefore: .zero, toleranceAfter: .zero)
        bringUpControls()
    }

    func toggleMute() {
        isMuted.toggle()
        player?.isMuted = isMuted
        UIImpactFeedbackGenerator(style: .light).impactOccurred()
    }

    func bringUpControls() {
        withAnimation(.easeIn(duration: 0.18)) { showControls = true }
        scheduleControlsAutohide()
    }

    private func scheduleControlsAutohide() {
        controlsTask?.cancel()
        controlsTask = Task { @MainActor in
            try? await Task.sleep(for: .seconds(3.5))
            guard !Task.isCancelled else { return }
            withAnimation(.easeOut(duration: 0.4)) { showControls = false }
        }
    }

    func tearDownPlayer() {
        player?.pause()
        isPlaying = false

        if let obs = timeObserver {
            player?.removeTimeObserver(obs)
            timeObserver = nil
        }
        if let obs = endObserver {
            NotificationCenter.default.removeObserver(obs)
            endObserver = nil
        }

        controlsTask?.cancel()
        controlsTask = nil
        playerItem = nil
        player = nil
        currentTime  = 0
        duration = 1
    }
}
