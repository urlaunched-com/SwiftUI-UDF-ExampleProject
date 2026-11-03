//
//  SearchRouteDependency.swift
//  Flick
//
//  Created by Bogdan Petkanych on 15.05.2026.
//  Copyright © 2026 urlaunched. All rights reserved.
//
import Foundation
import Common

/// The screens of other flows that Search leads to. The app builds them through ``SearchFeature/SearchEntryPoints``.
public enum SearchRouteDependency: Hashable {
    case imageContainer(path: String?, size: CGSize)
}
