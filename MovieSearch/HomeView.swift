//
//  HomeView.swift
//  MovieSearch
//
//  Created by Guillaume Richard on 22/01/2026.
//

import SwiftUI

struct HomeView: View {

    // Main Thread is for the UI
    // The image needs to be loaded asynchronously

    var heroTestTitle = Constants.testTitleURL
      
    var body: some View {
        // Geometry Reader got the available screen space minus the safe space
        // GeometryReader = Donne-moi les dimensions de l'espace disponible
        GeometryReader { geo in
            ScrollView {
                // The views load when they are needed
                LazyVStack {
                    // Loaded from a different thread not the main thread which is for the UI
                    // Possibilité de passer l'enum Phase à la place de image
                    AsyncImage(url: URL(string: heroTestTitle)) { image in
                        image
                            .resizable()
                            .scaledToFit()
//                            .overlay{
//                                LinearGradient(
//                                    stops: [Gradient.Stop(color: .clear, location: 0.8),    Gradient.Stop(color: .gradient, location: 1)],
//                                    startPoint: .top,
//                                    endPoint: .bottom
//                                )
//                            }
                        
                    } placeholder: {
                        // ProgressView sera activé le temps que l'image soit affiché.
                        // Le temps dépendra du temps de chargement.
                        ProgressView()
                    }
                    // GeometryReader mesure l'espace disponible, puis utilise ces mesures
                    // Dans ce cas précis la frame permet d'éviter que le layout saute une
                    // fois que l'image a chargé
                    // GeometryReader respecte les safe area.
                    // Ici full width et 85% de l'espace dispo en height.
                    .frame(width: geo.size.width, height: geo.size.height * 0.85)
                    
                    HStack(spacing: 20) {
                        // The buttons animation work but only on long press because we re
                        // in a scrollview. In fact the scrollview swipe gesture takes priority
                        // overt the button animations.
                        // Play Button
                        Button {
                            // What action to perform
                            
                        } label: {
                            // Design
                            Text(Constants.playString)
                            // Custom function define in the extension applies all the modifiers
                                .ghostButton()
                                
                        }
                        // Add to favorite button
                        Button {
                            // What action to perform
                            
                        } label: {
                            // Design
                            Text(Constants.favoriteString)
                            // Custom function define in the extension applies all the modifiers
                            // CMD + Click pour accéder au code source de la fonction
                                .ghostButton()
                        }
                    }
                    .padding(.bottom, 10)
                    HorizontalListView(header: Constants.trendingMovieString)
                    HorizontalListView(header: Constants.trendingTVString)
                    HorizontalListView(header: Constants.topRatedMovieString)
                    HorizontalListView(header: Constants.topRatedTVString)
                    
                }
                
            }
        }
        
        
    }
}

#Preview {
    HomeView()
}
