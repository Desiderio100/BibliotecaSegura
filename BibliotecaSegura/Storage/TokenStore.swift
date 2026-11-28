//
//  TokenStore.swift
//  BibliotecaSegura
//
//  Created by Desiderio Ortegon morton on 27/11/26.
//

import Foundation

enum TokenStore {
    static func save(_ token: String) { KeychainTokenStore.save(token) }
    static func load() -> String? { KeychainTokenStore.load() }
    static func clear() { KeychainTokenStore.clear() }
}
