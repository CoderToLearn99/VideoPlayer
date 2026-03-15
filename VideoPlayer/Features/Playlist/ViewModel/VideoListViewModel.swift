//
//  VideoListViewModel.swift
//  VideoPlayer
//
//  Created by Kaveri Patil on 14/03/26.
//

import SwiftUI

@Observable @MainActor
final class VideoListViewModel {
    
    private(set) var state:ViewState<[Video]> = .idle
    private(set) var paginationState: ViewState<Void> = .idle
    private(set) var hasMorePages = true
    
    private var currentPage = 1
    private var fetchTask: Task<Void, Never>?
    private let useCase: FetchPopularVideosUseCase
    
    init(useCase: FetchPopularVideosUseCase = FetchPopularVideosUseCase()) {
        self.useCase = useCase
    }
    
    func loadInitial() {
        fetchTask?.cancel()
        fetchTask = Task { await performInitialLoad() }
    }
    
    func loadNextPage() {
        guard !paginationState.isLoading, hasMorePages else { return }
        fetchTask?.cancel()
        fetchTask = Task { await performPaginationLoad() }
    }
    
    func retry() {
        loadInitial()
    }
    
    func cancelTasks() {
        fetchTask?.cancel()
        fetchTask = nil
    }
    
    private func performInitialLoad() async {
        state = .loading
        currentPage = 1
        
        do {
            try Task.checkCancellation()
            let page = try await useCase.execute(page: currentPage)
            try Task.checkCancellation()
            
            hasMorePages = page.hasNextPage
            state        = .success(page.videos)
            
        } catch is CancellationError {
            state = .idle
            
        } catch {
            state = .failure(AppError.from(error))
        }
    }
    
    private func performPaginationLoad() async {
        paginationState = .loading
        
        do {
            try Task.checkCancellation()
            
            let nextPage = currentPage + 1
            let page     = try await useCase.execute(page: nextPage)
            
            try Task.checkCancellation()
            currentPage = nextPage
            
            let existing = state.value ?? []
            let existingIDs = Set(existing.map(\.id))
            let fresh = page.videos.filter { !existingIDs.contains($0.id) }
            
            hasMorePages = page.hasNextPage
            state = .success(existing + fresh)
            paginationState = .idle
            
        } catch is CancellationError {
            paginationState = .idle
            
        } catch {
            paginationState = .failure(AppError.from(error))
        }
    }
}
