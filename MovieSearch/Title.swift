//
//  Title.swift
//  MovieSearch
//
//  Created by Guillaume Richard on 22/01/2026.
//

import Foundation

// Decodable allows Title to be created from an external Data Source
// Swift will automatically map the data to the struct's properties if the names match.

// Identifiable requires this STRUCT to have an id property that uniquely identifies each instance.


struct APIObject : Decodable {
    var results: [Title] = []
}


// Modeling du JSON Object

struct Title: Decodable, Identifiable {
    var id: Int?
    // title for the movie with optional because not present for TV Show
    var title: String?
    // name for the TV Show's name with optional because not present for movie
    var name: String?
    var overview: String?
    var posterPath: String?
}


//decoder.keyDecodingStrategy = .convertFromSnakeCase
