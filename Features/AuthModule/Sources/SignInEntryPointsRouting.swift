//
//  SignInEntryPointsRouting.swift
//  Flick
//
//  Created by Maksym Horobets on 03.11.2026.
//  © 2026 You are launched
//

import SwiftUI
import UDF

/// Builds the screens the sign-in form leads to. They belong to other flows, so the app builds them through
/// ``SignInFeature/SignInEntryPoints``.
struct SignInEntryPointsRouting<AppState: SignInFeature>: Routing {
    @ViewBuilder func view(for route: SignInRouteDependency) -> some View {
        AppState.SignInEntryPoints().view(for: route)
    }
}
