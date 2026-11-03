//
//  MyFavoritesEntryPoints.swift
//  Flick
//
//  Created by Maksym Horobets on 03.11.2026.
//  © 2026 You are launched
//

import SwiftUI
import UDF
import MyFavoritesModule

extension AppState {
    /// Builds the screens of other flows that My Favorites leads to.
    struct MyFavoritesEntryPoints: FeatureEntryPointProviding {
        @ViewBuilder
        func view(for entryPoint: MyFavoritesRouteDependency) -> some View {
            switch entryPoint {
            case let .imageContainer(path, size, type):
                AppRouter.image(size: size, path: path, type: type, isLoaderPresented: true)
            }
        }
    }
}
