//
//  CharacterListViewModel.swift
//  RickAndMortyDex
//
//  Created by José Manuel Sánchez Pérez on 26/08/25.
//
//  MVVM ViewModel: owns characters, loading & pagination; views stay declarative.
//  Clean Code: No networking in views; state changes are @Published and main-thread confined.

import Foundation

@MainActor
final class CharacterListViewModel: ObservableObject {
    // Public read-only state for the view layer
    @Published private(set) var characters: [RMCharacter] = []
    @Published private(set) var isLoading: Bool = false
    @Published var errorMessage: String? = nil
    
    // Pagination cursor: first page uses relative "character", subsequent pages use API "next"
    private var nextPagePath: String? = "character"
    
    // Networking dependency
    private let api = APIClient()
    
    // Attempts to prefetch the next page when the user scrolls near the end
    func fetchNextPageIfNeeded(currentItem: RMCharacter? = nil) async {
        guard !isLoading, let path = nextPagePath else { return }
        
        if let current = currentItem {
            // Trigger prefetch when the current row is close to the last items
            let thresholdIndex = characters.index(characters.endIndex, offsetBy: -5, limitedBy: characters.startIndex) ?? characters.startIndex
            let shouldPrefetch = characters.firstIndex(where: { $0.id == current.id }) == thresholdIndex
            if !shouldPrefetch { return }
        }
        await loadPage(path: path)
    }
    
    // Pull-to-refresh / manual reload
    func reload() async {
        // Reset pagination to first page
        nextPagePath = "character"
        // Clear current data
        characters = []
        await loadPage(path: "character")
    }
    
    // Core loader: fetches one page, updates list and next cursor
    private func loadPage(path: String) async {
        isLoading = true
        // Ensure loading flag is reset
        defer { isLoading = false }
        errorMessage = nil
        
        do {
            // Fetch and decode one page from the API
            let page: CharacterPage = try await api.get(path)
            characters.append(contentsOf: page.results)
            
            // Keep API-provided absolute "next" (or nil if there are no more pages)
            nextPagePath = page.info.next
        } catch let e as NetworkError {
            // Show a user-friendly error message surfaced by APIClient
            errorMessage = e.localizedDescription
        } catch {
            // Fallback unexpected error
            errorMessage = NetworkError.unknown(nil).localizedDescription
        }
    }
}
