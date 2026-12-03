//
//  RemoteConfigCallback.swift
//  RevenueMonkey
//
//  Created by Rick van der Linden on 27/05/2026.

import Foundation

struct RemoteConfigCallback: CacheKeyProviding {

    let cacheKey: String
    let completion: (Result<RemoteConfigFetchResult, BackendError>) -> Void

}

struct RemoteConfigFallbackCallback: CacheKeyProviding {

    let cacheKey: String
    let completion: (Result<RemoteConfigFallbackFetchResult, BackendError>) -> Void

}
