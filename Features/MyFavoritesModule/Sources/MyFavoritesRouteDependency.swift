//
//  MyFavoritesRouteDependency.swift
//  Flick
//
//  Created by Bogdan Petkanych on 21.07.2026.
//  Copyright © 2026 urlaunched. All rights reserved.
//

import Common
import UIKit

/// The screens of other flows that My Favorites leads to. The app builds them through
/// ``MyFavoritesFeature/MyFavoritesEntryPoints``.
public enum MyFavoritesRouteDependency: Hashable {
    case imageContainer(path: String?, size: CGSize, type: ImageType = .poster)
}
