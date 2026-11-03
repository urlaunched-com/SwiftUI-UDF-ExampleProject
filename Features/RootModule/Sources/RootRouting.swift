//
//  RootRouting.swift
//  Flick
//
//  Created by Maksym Horobets on 15.10.2026.
//  © 2026 You are launched
//

import SwiftUI
import UDF

// MARK: - Tab navigation paths

extension TabBarForm {
    var homeNavigationPath: NavigationPath {
        get { homeNavigationForm.path }
        set { homeNavigationForm.path = newValue }
    }

    var searchNavigationPath: NavigationPath {
        get { searchNavigationForm.path }
        set { searchNavigationForm.path = newValue }
    }

    var randomizerNavigationPath: NavigationPath {
        get { randomizerNavigationForm.path }
        set { randomizerNavigationForm.path = newValue }
    }

    var favoritesNavigationPath: NavigationPath {
        get { favoritesNavigationForm.path }
        set { favoritesNavigationForm.path = newValue }
    }

    var profileNavigationPath: NavigationPath {
        get { profileNavigationForm.path }
        set { profileNavigationForm.path = newValue }
    }
}
