//
//  RickAndMortyDexApp.swift
//  RickAndMortyDex
//
//  Created by José Manuel Sánchez Pérez on 26/08/25.
//

import SwiftUI

@main
struct RickAndMortyDexApp: App {
    var body: some Scene {
        WindowGroup {
            RootTabView()
                // Dark Mode
                .preferredColorScheme(.dark)
        }
    }
}
