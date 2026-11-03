//
//  ItemDetailsRouteDependency.swift
//  Flick
//
//  Created by Maksym Horobets on 03.11.2026.
//  © 2026 You are launched
//

import SwiftUI
import UDF
import Models
import Common

/// The screens of other flows that Item Details leads to. The app builds them through
/// ``ItemDetailsFeature/ItemDetailsEntryPoints``.
public enum ItemDetailsRouteDependency: Hashable {
    /// The reviews section embedded in the details page, owned by another flow.
    case reviews(ReviewsTarget)
    case imageContainer(path: String?, size: CGSize, type: ImageType = .poster)
}
