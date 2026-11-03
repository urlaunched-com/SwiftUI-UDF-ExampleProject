//
//  ReviewsEntryPoints.swift
//  Flick
//
//  Created by Maksym Horobets on 03.11.2026.
//  © 2026 You are launched
//

import SwiftUI
import UDF
import ReviewsModule

extension AppState {
    /// Builds the screens of other flows that Reviews leads to.
    struct ReviewsEntryPoints: FeatureEntryPointProviding {
        @ViewBuilder
        func view(for entryPoint: ReviewsRouteDependency) -> some View {
            switch entryPoint {
            case let .imageContainer(path, size, type):
                AppRouter.image(size: size, path: path, type: type, isLoaderPresented: true)
            }
        }
    }
}
