//
//  HomeRouteDependency.swift
//  Flick
//
//  Created by Bogdan Petkanych on 22.07.2026.
//  Copyright © 2026 urlaunched. All rights reserved.
//

import SwiftUI
import UDF
import Models
import Common

/// The screens of other flows that Home leads to. The app builds them through ``HomeFeature/HomeEntryPoints``.
public enum HomeRouteDependency {
    /// The details of a movie or a show, owned by another flow.
    case itemDetails(any Item)
    case imageContainer(path: String?, size: CGSize, type: ImageType = .poster, isLoaderPresented: Bool = true)
}
