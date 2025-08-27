//
//  CharacterRowView.swift
//  RickAndMortyDex
//
//  Created by José Manuel Sánchez Pérez on 26/08/25.
//

import SwiftUI

// One row in the list showing thumbnail + basic info.
struct CharacterRowView: View {
    let character: RMCharacter

    var body: some View {
        HStack(spacing: 12) {
            // Square thumbnail with rounded corners
            AsyncImage(url: character.image) { phase in
                switch phase {
                case .empty:
                    // While image loads
                    ProgressView()
                        .frame(width: 64, height: 64)
                case .success(let img):
                    img.resizable()
                        .scaledToFill()
                        .frame(width: 64, height: 64)
                        .clipShape(RoundedRectangle(cornerRadius: 12))
                case .failure(_):
                    // Fallback if image fails
                    Image(systemName: "photo")
                        .frame(width: 64, height: 64)
                @unknown default:
                    EmptyView().frame(width: 64, height: 64)
                }
            }

            // Name + secondary line
            VStack(alignment: .leading, spacing: 4) {
                Text(character.name).font(.headline)
                Text("\(character.species) • \(character.status)")
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
            }
            Spacer()
        }
        .padding(.vertical, 6)
        // Basic accessibility for VoiceOver
        .accessibilityElement(children: .combine)
        .accessibilityLabel("\(character.name), \(character.species), status \(character.status)")
    }
}
