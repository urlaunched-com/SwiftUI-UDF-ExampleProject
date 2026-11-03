//
//  ItemDetailsRouting.swift
//  Flick
//
//  Created by Maksym Horobets on 15.10.2026.
//  © 2026 You are launched
//

import SwiftUI
import UDF
import Models
import Common

// MARK: - Targets

public extension ItemDetailsTarget {
    init?(item: any Item) {
        switch item {
        case let movie as Movie: self = .movie(movie.id)
        case let show as Show: self = .show(show.id)
        default: return nil
        }
    }
}

extension CastSectionTarget {
    init?(item: any Item) {
        switch item {
        case let movie as Movie: self = .movie(movie.id)
        case let show as Show: self = .show(show.id)
        default: return nil
        }
    }
}

extension RecomendationTarget {
    init?(item: any Item) {
        switch item {
        case let movie as Movie: self = .movie(movie.id)
        case let show as Show: self = .show(show.id)
        default: return nil
        }
    }
}

extension ReviewsTarget {
    init?(item: any Item) {
        switch item {
        case let movie as Movie: self = .movie(movie.id)
        case let show as Show: self = .show(show.id)
        default: return nil
        }
    }
}
