//
//  MyFavoritesEntryPointsRouting.swift
//  Flick
//
//  Created by Maksym Horobets on 03.11.2026.
//  © 2026 You are launched
//

import SwiftUI
import UDF

/// Builds the screens the favorites page shows. They belong to other flows, so the app builds them through
/// ``MyFavoritesFeature/MyFavoritesEntryPoints``.
struct MyFavoritesEntryPointsRouting<AppState: MyFavoritesFeature>: Routing {
    @ViewBuilder func view(for route: MyFavoritesRouteDependency) -> some View {
        AppState.MyFavoritesEntryPoints().view(for: route)
    }
}
