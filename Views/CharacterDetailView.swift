//
//  CharacterDetailView.swift
//  RickAndMortyDex
//
//  Created by José Manuel Sánchez Pérez on 26/08/25.
//

//
//  CharacterDetailView.swift
//  RickAndMortyDex
//
//  Created by José Manuel Sánchez Pérez on 26/08/25.
//

import SwiftUI

// Detail screen for a single character (List → Detail).
struct CharacterDetailView: View {
    let character: RMCharacter   // Model passed from the list

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 16) {

                // Async image with loading and failure states
                AsyncImage(url: character.image) { phase in
                    switch phase {
                    case .empty:
                        // Image is still loading
                        ProgressView().frame(maxWidth: .infinity)
                    case .success(let img):
                        // Image loaded successfully
                        img.resizable()
                            .scaledToFit()
                            .clipShape(RoundedRectangle(cornerRadius: 16))
                    case .failure(_):
                        // Could not load image
                        Image(systemName: "photo").font(.largeTitle)
                    @unknown default:
                        EmptyView()
                    }
                }
                .accessibilityLabel("\(character.name) image")

                // Title
                Text(character.name).font(.largeTitle).bold()

                // Quick facts
                VStack(alignment: .leading, spacing: 8) {
                    Label("\(character.status)", systemImage: "heart.text.square")
                    Label("\(character.species)", systemImage: "leaf")
                    Label("Origin: \(character.origin.name)", systemImage: "globe.americas")
                    Label("Last known: \(character.location.name)", systemImage: "mappin.and.ellipse")
                    Label("Episodes: \(character.episode.count)", systemImage: "film")
                }
                .font(.body)
                .foregroundStyle(.secondary)
            }
            .padding()
        }
        // Navigation bar config
        .navigationTitle(character.name)
        .navigationBarTitleDisplayMode(.inline)
    }
}
