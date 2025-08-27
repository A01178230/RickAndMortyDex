//
//  RootTabView.swift
//  RickAndMortyDex
//
//  Created by José Manuel Sánchez Pérez on 26/08/25.
//

import SwiftUI

// App-wide TabView container (add more tabs here if needed).
struct RootTabView: View {
    var body: some View {
        TabView {
            // Main list of characters
            CharacterListView()
                .tabItem { Label("Home", systemImage: "person.3") }
        }
    }
}
