//
//  SignInEntryPoints.swift
//  Flick
//
//  Created by Maksym Horobets on 03.11.2026.
//  © 2026 You are launched
//

import SwiftUI
import UDF
import AuthModule

extension AppState {
    /// Builds the screens of other flows that Sign In leads to.
    struct SignInEntryPoints: FeatureEntryPointProviding {
        @ViewBuilder
        func view(for entryPoint: SignInRouteDependency) -> some View {
            switch entryPoint {
            case .resetPassword:
                Text("Reset Password")
            case .signUp:
                Text("Sign Up")
            }
        }
    }
}
