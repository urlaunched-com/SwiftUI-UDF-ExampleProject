//
//  RootRouteDependency.swift
//  Flick
//
//  Created by Maksym Horobets on 03.11.2026.
//  © 2026 You are launched
//

import SwiftUI
import UDF

/// The screens of other flows that the app shell shows. The app builds them through
/// ``RootFeature/RootEntryPoints``.
public enum RootRouteDependency: Hashable {
    case onboarding
    case signIn
    case home
    case search
    case randomizer
    case favorites
    case profile
}
