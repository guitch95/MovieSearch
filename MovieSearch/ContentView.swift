//
//  ContentView.swift
//  MovieSearch
//
//  Created by Guillaume Richard on 22/01/2026.
//

import SwiftUI

struct ContentView: View {
    var body: some View {
        // Création de 4 tabs dans la TabView, l'élément dans la closure est la page afficher lorsque la tab est sélectionnée
        TabView {
            Tab(Constants.homeString, systemImage: Constants.homeIconString) {
                HomeView()
            }
            Tab(
                Constants.upcomingString,
                systemImage: Constants.upcomingIconString
            ) {
                Text(Constants.upcomingString)
            }
            Tab(
                Constants.searchString,
                systemImage: Constants.searchIconString
            ) {
                Text(Constants.searchString)
            }
            Tab(
                Constants.favoriteString,
                systemImage: Constants.favoriteIconString
            ) {
                Text(Constants.favoriteString)
            }
        }
//         .tabViewStyle(.page) //Allows to scroll between pages like onboarding pages style.
//        .onAppear {
//            if let config = APIConfig.shared {
//                print(config.tmdbAPIKey)
//                print(config.tmdbBaseURL)
//            }
//        }
    }
}

#Preview {
    ContentView()
}
