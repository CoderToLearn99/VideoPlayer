//
//  VideoPlayerPageView.swift
//  VideoPlayer
//
//  Created by Kaveri Patil on 14/03/26.
//

import SwiftUI

struct VideoPlayerPageView: View {

    let initialVideo: Video
    let queue:        [Video]

    @State private var scrolledID:  Video.ID?
    @State private var showSidebar  = false
    @State private var ambientColor: Color = .black
    @Environment(\.dismiss) private var dismiss

    var body: some View {
        ZStack {
            ambientColor
                .ignoresSafeArea()
                .animation(.easeInOut(duration: 0.9), value: ambientColor)

            Color.black.opacity(0.55).ignoresSafeArea()

            ScrollView(.vertical) {
                LazyVStack(spacing: 0) {
                    ForEach(Array(queue.enumerated()), id: \.element.id) { index, video in
                        ReelCardView(
                            video:    video,
                            isActive: scrolledID == video.id,
                            onNext:   { advanceScroll(from: index) }
                        )
                        .containerRelativeFrame([.horizontal, .vertical])
                        .id(video.id)
                    }
                }
                .scrollTargetLayout()
            }
            .scrollTargetBehavior(.paging)
            .scrollPosition(id: $scrolledID)
            .scrollIndicators(.hidden)
            .ignoresSafeArea()

            topBar

            if showSidebar {
                sidebarPanel
                    .transition(.move(edge: .trailing))
                    .zIndex(20)
            }
        }
        .toolbar(.hidden, for: .navigationBar)
        .preferredColorScheme(.dark)
        .onAppear {
            scrolledID = initialVideo.id
            extractAmbientColor(from: initialVideo.thumbnailURL)
        }
        .onChange(of: scrolledID) { _, newID in
            guard let newID,
                  let video = queue.first(where: { $0.id == newID }) else { return }
            extractAmbientColor(from: video.thumbnailURL)
            if showSidebar {
                withAnimation(.spring(response: 0.3)) { showSidebar = false }
            }
        }
    }

    // MARK: - Top Bar

    private var topBar: some View {
        VStack {
            HStack {
                Button { dismiss() } label: {
                    Image(systemName: "chevron.left")
                        .font(.body.weight(.semibold))
                        .foregroundStyle(.white)
                        .padding(LayoutConstants
                            .getPadding(for: .small, multiplier: 2.5))
                        .background(.black.opacity(0.4), in: Circle())
                }

                Spacer()

                Button {
                    withAnimation(.spring(response: 0.38, dampingFraction: 0.82)) {
                        showSidebar.toggle()
                    }
                } label: {
                    Image(systemName: showSidebar ? "xmark" : "list.bullet")
                        .font(.body.weight(.semibold))
                        .foregroundStyle(.white)
                        .frame(width: 20)
                        .padding(LayoutConstants
                            .getPadding(for: .small, multiplier: 2.5))
                        .background(.black.opacity(0.4), in: Circle())
                }
            }
            .padding(.horizontal, LayoutConstants
                .getPadding(for: .medium, multiplier: 2.0))
            .padding(.top, LayoutConstants
                .getPadding(for: .large))
            Spacer()
        }
    }

    // MARK: - Sidebar

    private var sidebarPanel: some View {
        HStack(spacing: 0) {
            // Dimmed backdrop — tap to dismiss
            Color.black.opacity(0.35)
                .ignoresSafeArea()
                .onTapGesture {
                    withAnimation(.spring(response: 0.35)) { showSidebar = false }
                }

            VStack(alignment: .leading, spacing: 0) {
                HStack {
                    Text("Up Next")
                        .font(.title3.weight(.bold))
                        .foregroundStyle(.white)
                    Spacer()
                    Button {
                        withAnimation(.spring(response: 0.35)) { showSidebar = false }
                    } label: {
                        Image(systemName: "xmark.circle.fill")
                            .font(.title3)
                            .foregroundStyle(.white.opacity(0.5))
                    }
                }
                .padding(.horizontal, LayoutConstants
                    .getPadding(for: .medium, multiplier: 2.0))
                .padding(.top, LayoutConstants
                    .getPadding(for: .large, multiplier: 4.0))
                .padding(.bottom, LayoutConstants
                    .getPadding(for: .small, multiplier: 3.5))

                Divider().background(.white.opacity(0.12))

                ScrollView(showsIndicators: false) {
                    LazyVStack(spacing: 4) {
                        ForEach(queue) { video in
                            NextUpRowView(
                                video:             video,
                                isCurrentlyPlaying: video.id == scrolledID
                            )
                            .onTapGesture {
                                withAnimation(.spring(response: 0.45, dampingFraction: 0.85)) {
                                    scrolledID   = video.id
                                    showSidebar  = false
                                }
                            }
                        }
                    }
                    .padding(.horizontal, LayoutConstants
                        .getPadding(for: .medium))
                    .padding(.vertical, LayoutConstants
                        .getPadding(for: .medium))
                    .padding(.bottom, LayoutConstants
                        .getPadding(for: .medium, multiplier: 5.0))
                }
            }
            .frame(width: 280)
            .background(.ultraThinMaterial)
            .ignoresSafeArea()
        }
    }

    // MARK: - Navigation

    private func advanceScroll(from index: Int) {
        let next = index + 1
        guard next < queue.count else { return }
        withAnimation(.spring(response: 0.45, dampingFraction: 0.85)) {
            scrolledID = queue[next].id
        }
    }

    // MARK: - Ambient Colour

    private func extractAmbientColor(from url: URL?) {
        guard let url else { return }

        Task {
            guard let (data, _) = try? await URLSession.shared.data(from: url) else { return }
            let uiColor = await Task.detached(priority: .background) {
                extractDominantColor(from: data)
            }.value

            guard let uiColor else { return }
            withAnimation(.easeInOut(duration: 0.8)) {
                ambientColor = Color(uiColor)
            }
        }
    }
}
