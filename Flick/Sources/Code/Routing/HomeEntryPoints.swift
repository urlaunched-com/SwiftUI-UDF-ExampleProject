//
//  HomeEntryPoints.swift
//  Flick
//
//  Created by Maksym Horobets on 03.11.2026.
//  © 2026 You are launched
//

import SwiftUI
import UDF
import Models
import HomeModule
import ItemDetailsModule

extension AppState {
    /// Builds the screens of other flows that Home leads to.
    struct HomeEntryPoints: FeatureEntryPointProviding {
        @ViewBuilder
        func view(for entryPoint: HomeRouteDependency) -> some View {
            switch entryPoint {
            case let .itemDetails(item):
                if let target = ItemDetailsTarget(item: item) {
                    AppRouter.itemDetails(id: target)
                }
            case let .imageContainer(path, size, type, isLoaderPresented):
                AppRouter.image(size: size, path: path, type: type, isLoaderPresented: isLoaderPresented)
            }
        }
    }
}
