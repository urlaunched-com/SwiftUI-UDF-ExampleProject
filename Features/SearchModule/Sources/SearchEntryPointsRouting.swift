//
//  SearchEntryPointsRouting.swift
//  Flick
//
//  Created by Maksym Horobets on 03.11.2026.
//  © 2026 You are launched
//

import SwiftUI
import UDF

/// Builds the screens the search page shows. They belong to other flows, so the app builds them through
/// ``SearchFeature/SearchEntryPoints``.
struct SearchEntryPointsRouting<AppState: SearchFeature>: Routing {
    @ViewBuilder func view(for route: SearchRouteDependency) -> some View {
        AppState.SearchEntryPoints().view(for: route)
    }
}
