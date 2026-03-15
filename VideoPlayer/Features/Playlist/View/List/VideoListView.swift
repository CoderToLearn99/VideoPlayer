//
//  VideoListView.swift
//  VideoPlayer
//
//  Created by Kaveri Patil on 14/03/26.
//

import SwiftUI

struct VideoListView: View {

    @State private var viewModel = VideoListViewModel()
    private let columns = Array(repeating: GridItem(.flexible(), spacing: 2), count: 3)

    var body: some View {
        NavigationStack {
            ZStack {
                Color.black.ignoresSafeArea()
                contentView
            }
            .navigationTitle(LocalizableConstants.VideoList.title)
            .navigationBarTitleDisplayMode(.large)
            .toolbarColorScheme(.dark, for: .navigationBar)
            .toolbarBackground(.ultraThinMaterial, for: .navigationBar)
            .navigationDestination(for: Video.self) { video in
                VideoPlayerPageView(
                    initialVideo: video,
                    queue: viewModel.state.value ?? []
                )
            }
        }
        .onAppear {
            guard viewModel.state.isIdle else { return }
            viewModel.loadInitial()
        }
    }

    // MARK: - Content Switcher

    @ViewBuilder
    private var contentView: some View {
        switch viewModel.state {

        case .idle:
            Color.clear

        case .loading:
            ShimmerGridView(columns: columns)
                .transition(.opacity)

        case .success:
            gridContent
                .transition(.opacity.animation(.easeIn(duration: 0.3)))

        case .failure(let error):
            if error != .cancelled {
                ErrorStateView(message: error.localizedDescription) {
                    viewModel.retry()
                }
            }
        }
    }

    // MARK: - Grid

    private var gridContent: some View {
        ScrollView(showsIndicators: false) {
            LazyVGrid(columns: columns, spacing: 2) {

                ForEach(viewModel.state.value ?? []) { video in
                    NavigationLink(value: video as Video) {
                        VideoCardView(video: video)
                    }
                    .buttonStyle(.plain)
                }

                if viewModel.hasMorePages {
                    BottomSentinelView(paginationState: viewModel.paginationState) {
                        viewModel.loadNextPage()
                    }
                    .gridCellColumns(3)
                }
            }
        }
        .animation(.easeInOut(duration: 0.3), value: viewModel.state.value?.count)
    }
}

private struct BottomSentinelView: View {
    let paginationState: ViewState<Void>
    let onAppear: () -> Void

    var body: some View {
        Group {
            switch paginationState {
            case .loading:
                ProgressView()
                    .tint(.white.opacity(0.6))
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, LayoutConstants
                        .getPadding(for: .large, multiplier: 2.0))

            case .failure(let error):
                Text(error.localizedDescription)
                    .font(.caption)
                    .foregroundStyle(.white.opacity(0.5))
                    .padding(.vertical, LayoutConstants
                        .getPadding(for: .medium, multiplier: 2.0))
                    .onTapGesture { onAppear() }

            default:
                Color.clear.frame(height: 60)
            }
        }
        .onAppear(perform: onAppear)
    }
}
