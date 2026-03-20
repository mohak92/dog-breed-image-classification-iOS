//
//  ImageDisplayView.swift
//  PetBreed
//
//  Created by Mohak Tamhane on 10/14/24.
//

import SwiftUI

struct ImageDisplayView: View {
  @Binding var image: UIImage?
  @Binding var showSourceTypeActionSheet: Bool
  
  var body: some View {
    Group {
      if let image = image {
        // 1
        Image(uiImage: image)
          .resizable()
          .scaledToFit()
          .frame(maxWidth: .infinity, maxHeight: 300)
          .cornerRadius(10)
          .shadow(radius: 10)
          .onTapGesture {
            self.showSourceTypeActionSheet = true
          }
          .padding()
      } else {
        // 2
        VStack(spacing: 10) {
          Image(systemName: "photo.on.rectangle")
            .resizable()
            .scaledToFit()
            .frame(width: 100, height: 100)
            .foregroundColor(.gray)
          Text("Tap to Select an Image")
            .foregroundColor(.gray)
        }
        .frame(maxWidth: .infinity, maxHeight: 300)
        .background(Color.black.opacity(0.1))
        .cornerRadius(10)
        .shadow(radius: 10)
        .onTapGesture {
          self.showSourceTypeActionSheet = true
        }
        .padding()
      }
    }
  }
}

#Preview {
  ImageDisplayView(image: .constant(nil), showSourceTypeActionSheet: .constant(false))
}
