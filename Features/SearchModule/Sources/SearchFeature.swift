//
//  SearchFeature.swift
//  Flick
//
//  Created by Bogdan Petkanych on 21.07.2026.
//  Copyright © 2026 urlaunched. All rights reserved.
//
import UDF
import Common
import Models
import SwiftUI

public protocol SearchFeature: AppReducer {
    associatedtype Environments: SearchEnvironmentProviding
    /// The entry views of other flows that Search leads to. The app provides them.
    associatedtype SearchEntryPoints: FeatureEntryPointProviding<SearchRouteDependency>
    associatedtype SearchNetworkConnectivityForm: Search.NetworkConnectivityForm
    associatedtype SearchAllSearchItems: Storage<SearchItem>
    
    var searchFeatureState: SearchFeatureState<Self> { get }
    var networkConnectivityForm: SearchNetworkConnectivityForm { get }
    
    var allSearchItems: SearchAllSearchItems { get }
}

public struct SearchFeatureState<AppState: SearchFeature>: FeatureState {
    var searchForm = SearchForm()
    var searchFlow = SearchFlow()
    
    public init() {}
    
    public static func entryPoint(input: Void = ()) -> some View {
        SearchContainer<AppState>()
    }

    public static var destinations: some ViewModifier {}

    public static func registerMiddlewares(in store: any Store<AppState>) -> [MiddlewareWrapper<AppState>] {
        SearchMiddleware<AppState>.self
    }
}

public enum Search {
    public protocol NetworkConnectivityForm: UDF.Form {
        var satisfied: Bool { get }
    }
}

/// The live environments the Search flow's middleware needs. The host supplies them, so the flow
/// never depends on the API layer that builds them.
public protocol SearchEnvironmentProviding {
    static var search: SearchEnvironment { get }
}
