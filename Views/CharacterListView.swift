//
//  CharacterListView.swift
//  RickAndMortyDex
//
//  Created by José Manuel Sánchez Pérez on 26/08/25.
//

import SwiftUI

// Home screen: paginated list of characters (MVVM).
struct CharacterListView: View {
    // ViewModel owns data/loading/error state
    @StateObject private var vm = CharacterListViewModel()

    var body: some View {
        NavigationStack {
            Group {
                // 1) Initial loading state
                if vm.isLoading && vm.characters.isEmpty {
                    VStack(spacing: 8) {
                        ProgressView()
                        Text("Loading characters…")
                    }
                    .padding()

                // 2) Error state (offline / bad status / decoding)
                } else if let message = vm.errorMessage, vm.characters.isEmpty {
                    ErrorView(message: message) {
                        // Retry on tap
                        Task { await vm.reload() }
                    }

                // 3) Content state
                } else {
                    List {
                        // List rows → tap pushes to Detail view
                        ForEach(vm.characters) { c in
                            NavigationLink {
                                CharacterDetailView(character: c)
                            } label: {
                                CharacterRowView(character: c)
                            }
                            // Simple infinite scroll: prefetch next page near the end
                            .task { await vm.fetchNextPageIfNeeded(currentItem: c) }
                        }

                        // Tail loader shown while fetching next page
                        if vm.isLoading {
                            HStack { Spacer(); ProgressView(); Spacer() }
                        }
                    }
                    .listStyle(.plain)
                }
            }
            // Large title and a manual reload button
            .navigationTitle("Rick and Morty")
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button {
                        Task { await vm.reload() }
                    } label: {
                        Image(systemName: "arrow.clockwise")
                    }
                    .accessibilityLabel("Reload")
                }
            }
        }
        // Kick off initial load on appear
        .task { await vm.reload() }
    }
}
