//
//  SignInRouteDependency.swift
//  Flick
//
//  Created by Bogdan Petkanych on 06.05.2026.
//  Copyright © 2026 urlaunched. All rights reserved.
//
import SwiftUI

/// The screens of other flows that Sign In leads to. The app builds them through ``SignInFeature/SignInEntryPoints``.
public enum SignInRouteDependency: Hashable {
    case resetPassword
    case signUp
}
