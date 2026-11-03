//
//  ItemDetailsTarget.swift
//  Flick
//
//  Created by Bogdan Petkanych on 22.07.2026.
//  Copyright © 2026 urlaunched. All rights reserved.
//

import Models
import SwiftUI
import UDF

public enum ItemDetailsTarget: Hashable, Sendable {
    case movie(Movie.ID)
    case show(Show.ID)
}

/// Builds the details page an ``ItemDetailsTarget`` opens.
struct ItemDetailsTargetRouting<AppState: ItemDetailsFeature>: Routing {
    func view(for target: ItemDetailsTarget) -> some View {
        ItemDetailsContainer<AppState>(id: target)
            // A link that replaces the stack lands at the same depth as the page it replaces; a new identity
            // makes the new page load its own item instead of keeping the previous one.
            .id(target)
    }
}
