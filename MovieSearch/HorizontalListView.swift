//
//  HorizontalListView.swift
//  MovieSearch
//
//  Created by Guillaume Richard on 22/01/2026.
//

import SwiftUI

struct HorizontalListView: View {
    // Nous permets de définir une String pour le Header lorsque l'on appelle la View
    let header : String
    // Arrays containing our testURL images
    var titles = [
        Constants.testTitleURL,
        Constants.testTitleURL2,
        Constants.testTitleURL3
    ]
    
    var body: some View {
        VStack(alignment: .leading){
            Text(header)
                .font(.title)
            
            // Scrollview avec une direction horizontal
            ScrollView(.horizontal) {
                // Loads our views when needed
                LazyHStack {
                    // Loop au travers de l'array titles
                    ForEach(titles, id: \.self) { title in
                        // Pour chaque url on gère avec AsyncImage
                        AsyncImage(url: URL(string: title)){image in
                            image
                                .resizable()
                                .scaledToFit()
                                .clipShape(RoundedRectangle(cornerRadius: 10))
                            
                        } placeholder: {
                            ProgressView()
                            
                        }
                        .frame(width: 120, height: 200)

                        
                    }
                    
                }
                
            }
        }
        .frame(height: 250)
        .padding(10)
    }
}

#Preview {
    HorizontalListView(header: Constants.trendingMovieString)
}
