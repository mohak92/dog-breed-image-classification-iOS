//
//  ContentView.swift
//  PetBreed
//
//  Created by Mohak Tamhane on 10/14/24.
//

import SwiftUI

import SwiftUI

struct ContentView: View {
    var body: some View {
        NavigationView {
            VStack {
                Text("Dog Breed Decctor!")
                    .font(.title)
                    .padding()
                Text("Detect Golden Retriever, German Shepherd, or Pomeranian")
                    .font(.title3)
                    .padding()
                NavigationLink {
                    BreedDetectionView()
                } label: {
                    Text("Start Dog Breed Detection")
                        .font(.headline)
                        .padding()
                }
            }
        }
    }
}


struct ContentView_Previews: PreviewProvider {
    static var previews: some View {
        ContentView()
    }
}
