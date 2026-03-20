//
//  EmotionDetectionView.swift
//  PetBreed
//
//  Created by Mohak Tamhane on 10/14/24.
//


import SwiftUI

struct BreedDetectionView: View {
    
    @State private var isShowingImagePicker = false
    @State private var showSourceTypeActionSheet = false
    @StateObject private var viewModel = BreedDetectionViewModel()
    @State private var sourceType: UIImagePickerController.SourceType = .photoLibrary
    
    var body: some View {
        VStack(spacing: 20) {
            ImageDisplayView(image: $viewModel.image, showSourceTypeActionSheet: $showSourceTypeActionSheet)
            
            if let breed = viewModel.breed, let accuracy = viewModel.accuracy {
                BreedResultView(breed: breed, accuracy: accuracy)
            }
            
            ActionButtonsView(image: $viewModel.image, classifyImage: viewModel.classifyImage, reset: viewModel.reset)
        }
        .navigationTitle("Breed Detection")
        .actionSheet(isPresented: $showSourceTypeActionSheet) {
            ActionSheet(title: Text("Select Image Source"), message: nil, buttons: [
                .default(Text("Camera")) {
                    self.sourceType = .camera
                    self.isShowingImagePicker = true
                },
                .default(Text("Photo Library")) {
                    self.sourceType = .photoLibrary
                    self.isShowingImagePicker = true
                },
                .cancel()
            ])
        }
        .sheet(isPresented: $isShowingImagePicker) {
            ImagePicker(image: self.$viewModel.image, sourceType: self.$sourceType)
        }
    }
    
}

#Preview {
    BreedDetectionView()
}
