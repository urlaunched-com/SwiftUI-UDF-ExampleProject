//
//  ReviewsRouteDependency.swift
//  Flick
//
//  Created by Maksym Horobets on 15.10.2026.
//  © 2026 You are launched
//

import SwiftUI
import UDF
import Models
import Common

/// The screens of other flows that Reviews leads to. The app builds them through ``ReviewsFeature/ReviewsEntryPoints``.
public enum ReviewsRouteDependency: Hashable {
    case imageContainer(path: String?, size: CGSize, type: ImageType = .poster)
}
