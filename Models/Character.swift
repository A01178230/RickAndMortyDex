//
//  Character.swift
//  RickAndMortyDex
//
//  Created by José Manuel Sánchez Pérez on 26/08/25.
//

import Foundation

// Top-level paginated response from the API
struct CharacterPage: Decodable {
    // Pagination info (count/pages/next/prev)
    let info: PageInfo
    // Actual page results
    let results: [RMCharacter]
}

// Pagination metadata
struct PageInfo: Decodable {
    let count: Int
    let pages: Int
    // Absolute URL to the next page, or nil
    let next: String?
    let prev: String?
}

// Main character model (conforms to Identifiable for List/ForEach)
struct RMCharacter: Identifiable, Decodable, Hashable {
    let id: Int
    let name: String
    let status: String
    let species: String
    let type: String
    let gender: String
    let origin: NamedRef
    let location: NamedRef
    // Remote image URL
    let image: URL
    // Episodes the character appears in
    let episode: [URL]
    let url: URL
    // Creation timestamp (decoded as ISO-8601)
    let created: Date
}

// Simple "name + url" reference used by origin/location
struct NamedRef: Decodable, Hashable {
    let name: String
    let url: String
}
