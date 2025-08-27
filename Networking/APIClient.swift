//
//  APIClient.swift
//  RickAndMortyDex
//
//  Created by José Manuel Sánchez Pérez on 26/08/25.
//
//  GETs and decodes JSON into T. Accepts absolute or relative paths.
//  Clean Code: Single Responsibility (networking only), central decoding & error mapping.

import Foundation

// App-level network error mapping to user-friendly messages
enum NetworkError: LocalizedError {
    case badURL
    case offline
    case badStatus(Int)
    case decoding
    case unknown(URLError?)
    
    var errorDescription: String? {
        switch self {
        case .badURL: return "The API endpoint seems incorrect."
        case .offline: return "No internet connection. Please try again."
        case .badStatus(let code): return "Server error (status \(code))."
        case .decoding: return "We couldn't read the server response."
        case .unknown: return "Unexpected network error."
        }
    }
}

struct APIClient {
    // Base for relative paths like "character"
    let baseURL = URL(string: "https://rickandmortyapi.com/api/")!

    // Generic GET that returns any Decodable type T
    func get<T: Decodable>(_ pathOrURL: String) async throws -> T {
        // Allow passing either a full URL (absolute) or a relative path
        let url: URL
        if let absolute = URL(string: pathOrURL), absolute.scheme != nil {
            url = absolute
        } else if let relative = URL(string: pathOrURL, relativeTo: baseURL) {
            url = relative
        } else {
            throw NetworkError.badURL
        }

        // Basic request configuration
        var req = URLRequest(url: url)
        req.httpMethod = "GET"
        req.timeoutInterval = 20

        do {
            // Execute request
            let (data, response) = try await URLSession.shared.data(for: req)
            // Validate HTTP response
            guard let http = response as? HTTPURLResponse else { throw NetworkError.unknown(nil) }
            guard 200..<300 ~= http.statusCode else { throw NetworkError.badStatus(http.statusCode) }

            // JSON decoder that supports ISO8601 with optional fractional seconds
            let decoder = JSONDecoder()
            decoder.dateDecodingStrategy = .custom { decoder in
                let container = try decoder.singleValueContainer()
                let str = try container.decode(String.self)
                
                let fmt = ISO8601DateFormatter()
                fmt.formatOptions = [.withInternetDateTime, .withFractionalSeconds]
                if let d = fmt.date(from: str) {
                    return d
                }
                let fallback = ISO8601DateFormatter()
                fallback.formatOptions = [.withInternetDateTime]
                if let d2 = fallback.date(from: str) {
                    return d2
                }
                throw DecodingError.dataCorruptedError(
                    in: container,
                    debugDescription: "Invalid ISO-8601 date: \(str)"
                )
            }

            // Decode into the requested type
            return try decoder.decode(T.self, from: data)
        } catch let urlError as URLError {
            // Map connectivity issues to a clear offline error
            if urlError.code == .notConnectedToInternet { throw NetworkError.offline }
            throw NetworkError.unknown(urlError)
        } catch let e as NetworkError {
            // Re-throw already mapped NetworkError
            throw e
        } catch {
            // Any other decoding issue
            throw NetworkError.decoding
        }
    }
}
