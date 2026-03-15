//
//  ViewState.swift
//  VideoPlayer
//
//  Created by Kaveri Patil on 14/03/26.
//

enum ViewState<T: Sendable>: Sendable {
    case idle
    case loading
    case success(T)
    case failure(AppError)

    var value: T? {
        guard case .success(let data) = self else { return nil }
        return data
    }

    var isLoading: Bool {
        if case .loading = self { return true }
        return false
    }

    var isIdle: Bool {
        if case .idle = self { return true }
        return false
    }
}

extension ViewState: Equatable where T: Equatable {
    static func == (lhs: ViewState<T>, rhs: ViewState<T>) -> Bool {
        switch (lhs, rhs) {
        case (.idle, .idle),
             (.loading, .loading): return true
        case (.success(let a), .success(let b)): return a == b
        case (.failure(let a), .failure(let b)): return a == b
        default: return false
        }
    }
}
