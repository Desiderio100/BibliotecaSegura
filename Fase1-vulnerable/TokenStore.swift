//
//  TokenStore.swift
//  BibliotecaSegura
//
//  Created by Desiderio Ortegon morton on 27/11/26.
//

import Foundation

enum TokenStore {
    static func save(_ token: String) { InsecureTokenStore.save(token) }
    static func load() -> String? { InsecureTokenStore.load() }
    static func clear() { InsecureTokenStore.clear() }
}
