//
//  ErrorView.swift
//  RickAndMortyDex
//
//  Created by José Manuel Sánchez Pérez on 26/08/25.
//

import SwiftUI

// Reusable error UI with a message and a retry action button.
struct ErrorView: View {
    // Text to show to the user
    let message: String
    // Callback when tapping "Try again"
    let onRetry: () -> Void
    
    var body: some View {
        VStack(spacing: 12) {
            // Icon to indicate a connectivity/error problem
            Image(systemName: "wifi.exclamationmark").font(.largeTitle)
            // Human-readable error message
            Text(message).multilineTextAlignment(.center)
            // Primary retry button
            Button("Try again", action: onRetry)
                .buttonStyle(.borderedProminent)
        }
        .padding()
        // Basic accessibility: treat stack as one element with a clear label
        .accessibilityElement(children: .combine)
        .accessibilityLabel("Error: \(message). Double tap to retry.")
    }
}
