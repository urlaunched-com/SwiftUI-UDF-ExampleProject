//
//  SearchContainer.swift
//  Flick
//
//  Created by Oksana Fedorchuk on 22.05.2023.
//  Copyright © 2023 urlaunched.com. All rights reserved.
//

import SwiftUI
import UDF
import Common
import Models
import SwiftUI_Kit

struct SearchContainer<F: SearchFeature>: Container {
    typealias ContainerComponent = SearchComponent<SearchEntryPointsRouting<F>>

    func scope(for state: F) -> Scope {
        state.searchFeatureState.searchForm
    }
    
    init() {}

    func map(store: EnvironmentStore<F>) -> ContainerComponent.Props {
        .init(
            searchText: store.$state.searchFeatureState.searchForm.searchText.didSet { _, _ in
                store.dispatch(Actions.LoadPage(id: SearchFlow.id))
            },
            itemIds: store.state.searchFeatureState.searchForm.items,
            searchItemById: store.state.allSearchItems.by(id:),
            genreById: { _ in .testItem() },
            loadMoreAction: loadNewPageIfNeeded,
            router: .init(routing: SearchEntryPointsRouting<F>())
        )
    }

    func onContainerDidLoad(store: EnvironmentStore<F>) {
        store.dispatch(Actions.LoadPage(id: SearchFlow.id))
    }
}

// MARK: - Props

private extension SearchContainer {
    func loadNewPageIfNeeded() {
        guard case let .number(currentPage) = store.state.searchFeatureState.searchForm.page,
              case .none = store.state.searchFeatureState.searchFlow else { return }

        store.dispatch(
            Actions.LoadPage(
                pageNumber: currentPage + 1,
                id: SearchFlow.id
            )
        )
    }
}
