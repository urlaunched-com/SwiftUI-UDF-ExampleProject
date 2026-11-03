//
//  AppRouter.swift
//  Flick
//
//  Created by Bogdan Petkanych on 01.09.2026.
//  Copyright © 2026 urlaunched. All rights reserved.
//

import UDF
import SwiftUI
import AuthModule
import Common
import HomeModule
import ImageModule
import ItemDetailsModule
import Models
import MyFavoritesModule
import OnboardingModule
import ReviewsModule
import RootModule
import SearchModule
import SettingsModule

/// Entry points of every flow module the app composes.
enum AppRouter {
    static func root() -> some View {
        RootFeatureState<AppState>.entryPoint()
    }

    static func onboarding() -> some View {
        OnboardingFeatureState<AppState>.entryPoint()
    }

    static func signIn() -> some View {
        SignInFeatureState<AppState>.entryPoint()
    }

    static func home() -> some View {
        HomeFeatureState<AppState>.entryPoint()
    }

    static func search() -> some View {
        SearchFeatureState<AppState>.entryPoint()
    }

    static func myFavorites() -> some View {
        MyFavoritesFeatureState<AppState>.entryPoint(input: ())
    }

    static func settings() -> some View {
        SettingsFeatureState<AppState>.entryPoint()
    }

    static func itemDetails(id: ItemDetailsTarget) -> some View {
        ItemDetailsFeatureState<AppState>.entryPoint(input: id)
    }

    static func reviews(id: ReviewsTarget) -> some View {
        ReviewsFeatureState<AppState>.entryPoint(input: id)
    }

    static func image(
        size: CGSize,
        path: String?,
        type: ImageType = .poster,
        isLoaderPresented: Bool = true
    ) -> some View {
        let input = ImageFeatureState<AppState>.Input(size: size, path: path, type: type, isLoaderPresented: isLoaderPresented)
        return ImageFeatureState<AppState>.entryPoint(input: input)
    }
}
