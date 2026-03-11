//
//  Constants.swift
//  MovieSearch
//
//  Created by Guillaume Richard on 22/01/2026.
//

import Foundation
import SwiftUI

struct Constants {
    // static assigne la variable à la struct elle même, pas aux instances
    // Une seule valeur pour TOUTE la Struct
    static let homeString = "Accueil"
    static let upcomingString = "À venir"
    static let searchString = "Rechercher"
    static let favoriteString = "Favoris"
    static let playString = "Lecture"
    static let trendingMovieString = "Tendances Actuelles Films"
    static let trendingTVString = "Tendances Actuelles Séries"
    static let topRatedMovieString = "Meilleurs Films"
    static let topRatedTVString = "Meilleurs Séries"

    // Icônes
    static let homeIconString = "house"
    static let upcomingIconString = "play.circle"
    static let searchIconString = "magnifyingglass"
    static let favoriteIconString = "heart"

    static let testTitleURL =
    "https://image.tmdb.org/t/p/original/wGTuP1QeLPP2ovXMT9FgzV4pgOs.jpg"
    static let testTitleURL2 =
    "https://image.tmdb.org/t/p/original/qJ2tW6WMUDux911r6m7haRef0WH.jpg"
    static let testTitleURL3 =
    "https://image.tmdb.org/t/p/original/oGzH1P6w59UlkbxivvmHsiGsUKG.jpg"
}

// Les extensions nous permettent d'ajouter des fonctionnalités pour un TYPE qui existe déjà sans en modifier l'original.
// Ici le TYPE est TEXT

extension Text {
    // some View est un opaque return, on sait que ça va retourner une View mais ça nous laisse la flexibilité de définir comment elle sera.
    func ghostButton() -> some View {
        self.frame(width: 100, height: 45)
            .foregroundStyle(.buttonText)
            .fontWeight(.semibold)
            .background(Capsule().stroke(.buttonBorder, lineWidth: 3))
    }
}
