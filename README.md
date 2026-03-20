# PetBreed

PetBreed is an iOS app that identifies dog breeds from photos using on-device machine learning. You pick or capture an image, run **Detect Breed**, and see the predicted breed plus a confidence score—no network required after the app is installed.

## Features

- **On-device inference** — [Core ML](https://developer.apple.com/machine-learning/core-ml/) and [Vision](https://developer.apple.com/documentation/vision) (`VNCoreMLRequest`) classify images locally.
- **Camera or photo library** — Choose a picture via `UIImagePickerController` wrapped in SwiftUI (`ImagePicker`).
- **Clear results** — Shows the top prediction and confidence as a percentage.

The home screen describes the app as targeting **Golden Retriever**, **German Shepherd**, and **Pomeranian** (the bundled model’s class set is defined by the trained `DogBreedClassifier`).

## Requirements

| Item | Version / notes |
|------|------------------|
| Xcode | 16+ (project created with Xcode 16) |
| iOS deployment target | **18.0** |
| Swift | SwiftUI app lifecycle |

**Bundle identifier:** `com.mohak.PetBreed`  
**Marketing version:** 1.0

## Project structure

```
PetBreed/
├── PetBreedApp.swift              # App entry, hosts ContentView
├── Views/
│   ├── ContentView.swift          # Landing screen + navigation to detection
│   ├── BreedDetectionView.swift   # Main flow: image, results, actions
│   ├── BreedResultView.swift      # Breed + accuracy display
│   ├── ActionButtonsView.swift    # Detect / reset
│   └── ImageDisplayView.swift     # Placeholder or selected image
├── ViewModel/
│   └── BreedDetectionViewModel.swift  # State, resize, classification trigger
├── Helper/
│   ├── BreedClassifier.swift      # Vision + Core ML wrapper
│   ├── ImagePicker.swift          # UIKit image picker bridge
│   └── DogBreedClassifier.mlpackage   # Core ML image classifier
└── Assets.xcassets
```

## How it works

1. **Image input** — The user taps the image area and selects **Camera** or **Photo Library**.
2. **Preprocessing** — `BreedDetectionViewModel` resizes the image to **224×224** before inference (common input size for image classifiers).
3. **Inference** — `BreedClassifier` builds a `VNCoreMLModel` from `DogBreedClassifier`, runs a `VNCoreMLRequest`, and takes the **highest-confidence** `VNClassificationObservation`.
4. **UI** — The predicted label and confidence are shown in `BreedResultView`; **Select Another Image** clears state.

The Core ML package was produced with **Create ML** (metadata lists author Mohak Tamhane). Training timestamps are embedded in the model metadata under `PetBreed/Helper/DogBreedClassifier.mlpackage/`.

## Building and running

1. Open `PetBreed.xcodeproj` in Xcode.
2. Select an iPhone simulator or a physical device (camera requires a real device).
3. Build and run (**⌘R**).

### Permissions

- **Camera** — `NSCameraUsageDescription` is set in the target build settings: *“We need to access your camera to be able to take a dog pic for breed detection.”*

If you add stricter photo-library APIs or hit permission issues on newer iOS versions, you may need to add `NSPhotoLibraryUsageDescription` (or the limited-library variant) in the target’s Info settings.

## Replacing or retraining the model

1. Train or export a new image classifier in Create ML (or convert a compatible model to Core ML).
2. Add the `.mlpackage` to the project (replacing `DogBreedClassifier.mlpackage` if you keep the same name).
3. If the generated Swift class name changes, update `BreedClassifier.swift` to use the new `MLModel` wrapper class Xcode generates.

## License

No license file is included in this repository. Add one if you plan to distribute or open-source the project.

---

**Author:** Mohak Tamhane (per Core ML model metadata and project attribution)
