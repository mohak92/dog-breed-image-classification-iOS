//
//  EmotionResultView.swift
//  PetBreed
//
//  Created by Mohak Tamhane on 10/14/24.
//


import SwiftUI

struct BreedResultView: View {
    let breed: String
    let accuracy: String
    
    var body: some View {
        VStack(spacing: 5) {
            Text("Detected Breed: \(breed)")
                .font(.title2)
                .padding(.bottom)
            Text("Accuracy: \(accuracy)")
                .font(.subheadline)
                .foregroundColor(.secondary)
        }
        .padding()
        .background(Color.blue.opacity(0.1))
        .cornerRadius(10)
        .shadow(radius: 10)
    }
}

#Preview {
    BreedResultView(breed: "Golden Retriever", accuracy: "100%")
}
