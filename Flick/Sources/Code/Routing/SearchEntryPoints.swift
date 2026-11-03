//
//  SearchEntryPoints.swift
//  Flick
//
//  Created by Maksym Horobets on 03.11.2026.
//  © 2026 You are launched
//

import SwiftUI
import UDF
import Common
import SearchModule

extension AppState {
    /// Builds the screens of other flows that Search leads to.
    struct SearchEntryPoints: FeatureEntryPointProviding {
        @ViewBuilder
        func view(for entryPoint: SearchRouteDependency) -> some View {
            switch entryPoint {
            case let .imageContainer(path, size):
                AppRouter.image(size: size, path: path, type: .poster, isLoaderPresented: true)
            }
        }
    }
}
