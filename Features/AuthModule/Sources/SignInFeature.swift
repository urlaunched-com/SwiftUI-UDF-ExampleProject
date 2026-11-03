//
//  SignInFeature.swift
//  Flick
//
//  Created by Bogdan Petkanych on 17.07.2026.
//  Copyright © 2026 urlaunched. All rights reserved.
//

import UDF
import Common
import SwiftUI

public protocol SignInFeature: AppReducer {
    /// The entry views of other flows that Sign In leads to. The app provides them.
    associatedtype SignInEntryPoints: FeatureEntryPointProviding<SignInRouteDependency>

    var signInFeatureState: SignInFeatureState<Self> { get }
}

public struct SignInFeatureState<AppState: SignInFeature>: FeatureState {
    var signInForm = SignInForm()
    var signInFlow = SignInFlow()
    
    public init() {}
    
    public static func entryPoint(input: Void = ()) -> some View {
        SignInContainer<AppState>()
    }

    public static var destinations: some ViewModifier {}

    public static func registerMiddlewares(in store: any Store<AppState>) -> [MiddlewareWrapper<AppState>] {
    }
}
