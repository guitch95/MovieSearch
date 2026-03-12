//
//  APIConfig.swift
//  MovieSearch
//
//  Created by Guillaume Richard on 12/03/2026.
//

import Foundation

// Decodable is needed because APIConfig will be created by an external source (here it's the JSON file)

struct APIConfig: Decodable {
    let tmdbBaseURL: String
    let tmdbAPIKey: String
    
    // Singleton pattern here, that ensures only one instance of APIConfig is created here.
    // Singleton are good for Centralized resource management and usage.
    static let shared: APIConfig? = {
        do {
            return try loadConfig()
        } catch {
            // The app can handle the problem without crashing, that's why we make APIConfig Optional and return nil.
            // Ici le error.localizedDescription sera l'erreur que l'on a définit
            print("Failed to load API config: \(error.localizedDescription)")
            return nil
        }
    }()
    // The parentheses are used to immediately execute the closure at runtime.
    
    // Private keyword restricts this functions access to only within the APIConfig file. This ensures the logic for loading can't be called directory from outside.
    // Our singleton "shared" is static which means it can be called anywhere in the project therefore the function must also be static since it'll be
    // going inside the singleton.
    
    private static func loadConfig() throws -> APIConfig {
        guard let url = Bundle.main.url(forResource: "APIConfig", withExtension: "json") else {
            throw APIConfigError.fileNotFound
        }
        
        do {
            // Load the content of the APIConfig file from the url we made above.
            // try is needed here because Data(contentsOf) can throw an error.
            let data = try Data(contentsOf: url)
            // try to decode and return the data as an APIConfig struct
            return try JSONDecoder().decode(APIConfig.self, from: data)
        // We specify the DecodingError to know exactly what went wrong with the decoding process.
        // Decoding errors are really specific and this helps during debug phase.
        } catch let error as DecodingError {
            // catch will only run if an error is happening in the DO block.
            throw APIConfigError.decodingFailed(underlyingError: error)
        } catch {
            throw APIConfigError.dataLoadingFailed(underlyingError: error)
        }
    }
}
