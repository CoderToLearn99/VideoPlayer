//
//  ErrorStateView.swift
//  VideoPlayer
//
//  Created by Kaveri Patil on 14/03/26.
//

import SwiftUI

struct ErrorStateView: View {
    let message:  String
    let onRetry:  () -> Void

    var body: some View {
        VStack(spacing: 24) {
            Image(systemName: "wifi.exclamationmark")
                .font(.system(size: 52, weight: .light))
                .foregroundStyle(.white.opacity(0.5))

            VStack(spacing: 8) {
                Text("Something went wrong")
                    .font(.headline).foregroundStyle(.white)
                Text(message)
                    .font(.subheadline)
                    .foregroundStyle(.white.opacity(0.6))
                    .multilineTextAlignment(.center)
                    .padding(.horizontal, LayoutConstants
                        .getPadding(for: .medium, multiplier: 5.0))
            }

            Button(action: onRetry) {
                Label("Try Again", systemImage: "arrow.clockwise")
                    .font(.subheadline.weight(.semibold))
                    .foregroundStyle(.white)
                    .padding(.horizontal, LayoutConstants
                        .getPadding(for: .medium, multiplier: 3.5))
                    .padding(.vertical, LayoutConstants
                        .getPadding(for: .large))
                    .background(Capsule().fill(.white.opacity(0.14)))
            }
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
    }
}
