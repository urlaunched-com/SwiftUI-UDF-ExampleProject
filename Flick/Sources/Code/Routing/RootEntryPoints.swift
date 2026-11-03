//
//  RootEntryPoints.swift
//  Flick
//
//  Created by Maksym Horobets on 03.11.2026.
//  © 2026 You are launched
//

import SwiftUI
import UDF
import RootModule

extension AppState {
    /// Builds the flows that the app shell shows in its tabs and onboarding.
    struct RootEntryPoints: FeatureEntryPointProviding {
        @ViewBuilder
        func view(for entryPoint: RootRouteDependency) -> some View {
            switch entryPoint {
            case .onboarding:
                AppRouter.onboarding()
            case .signIn:
                AppRouter.signIn()
            case .home:
                AppRouter.home()
                    .appRoutes()
            case .search:
                AppRouter.search()
                    .appRoutes()
            case .randomizer:
                Text("Randomizer")
                    .appRoutes()
            case .favorites:
                AppRouter.myFavorites()
                    .appRoutes()
            case .profile:
                AppRouter.settings()
                    .appRoutes()
            }
        }
    }
}
