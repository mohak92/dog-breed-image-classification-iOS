//
//  BreedDisplayName.swift
//  PetBreed
//

import Foundation

enum BreedDisplayName {
    /// Maps raw class labels like `n02085620-Chihuahua` or `n02086646-Blenheim_spaniel` to display text.
    static func format(rawIdentifier: String) -> String {
        let slug = synsetSlug(from: rawIdentifier) ?? rawIdentifier
        return slug
            .replacingOccurrences(of: "_", with: " ")
            .capitalized
    }

    /// Returns the portion after `n########-` when the string matches ImageNet-style synset IDs.
    private static func synsetSlug(from raw: String) -> String? {
        let pattern = "^n\\d+-(.+)$"
        guard let regex = try? NSRegularExpression(pattern: pattern),
              let match = regex.firstMatch(in: raw, range: NSRange(raw.startIndex..., in: raw)),
              match.numberOfRanges > 1,
              let range = Range(match.range(at: 1), in: raw) else {
            return nil
        }
        return String(raw[range])
    }
}
