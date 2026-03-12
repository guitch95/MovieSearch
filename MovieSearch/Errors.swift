//
//  Errors.swift
//  MovieSearch
//
//  Created by Guillaume Richard on 12/03/2026.
//

import Foundation

// Handling Error

// Conformed to Error and LocalizedError Protocol
// Error allows the enum to be used for throwing errors in functions
// LocalizedError enables us to provide more user-friendly messages or logs.

enum APIConfigError: Error, LocalizedError {
    
    // dataLoadingFailed and decodingFailed cases both include an underlyingError because these error can occur for multiple reasons
    // for example DataLoadingFailed might happen because the file is corrupted or maybe the app doesn't have the right permission to read
    // the file. By including the underlyingError we can capture the exact system error and use it for debugging.
    
    case fileNotFound
    case dataLoadingFailed(underlyingError: Error)
    case decodingFailed(underlyingError: Error)
    
    // The errorDescription String is an optional because it conforms to LocalizedError which is also an optional.
    var errorDescription: String? {
        switch self {
        case .fileNotFound:
            return "API configuration file not found."
        case .dataLoadingFailed(let error):
            return "Failed to load data from API configuration file: \(error.localizedDescription)."
        case .decodingFailed(let error):
            return "Failed to decode API configuration: \(error.localizedDescription)."

        }
    }
}

enum Network: Error, LocalizedError {
    case badURLResponse(underlyingError: Error)
}
