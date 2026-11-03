//
//  ItemDetailsEntryPoints.swift
//  Flick
//
//  Created by Maksym Horobets on 03.11.2026.
//  © 2026 You are launched
//

import SwiftUI
import UDF
import ItemDetailsModule

extension AppState {
    /// Builds the screens of other flows that Item Details leads to.
    struct ItemDetailsEntryPoints: FeatureEntryPointProviding {
        @ViewBuilder
        func view(for entryPoint: ItemDetailsRouteDependency) -> some View {
            switch entryPoint {
            case let .reviews(target):
                AppRouter.reviews(id: target)
            case let .imageContainer(path, size, type):
                AppRouter.image(size: size, path: path, type: type, isLoaderPresented: true)
            }
        }
    }
}
