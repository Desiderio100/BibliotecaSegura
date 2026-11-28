//
//  InsecureTokenStore.swift
//  BibliotecaSegura
//
//  Created by Desiderio Ortegon morton on 27/11/26.
//

import Foundation

/// ADVERTENCIA: almacena el token en texto plano en UserDefaults.
/// Cualquier proceso con acceso al contenedor de la app (o un backup
/// sin cifrar) puede leerlo directamente. Se usa solo en la Fase 1
/// para demostrar el ataque de robo de token (Fase 2, Ataque 2).
enum InsecureTokenStore {
    private static let key = "jwt_token"

    static func save(_ token: String) {
        UserDefaults.standard.set(token, forKey: key)
    }

    static func load() -> String? {
        UserDefaults.standard.string(forKey: key)
    }

    static func clear() {
        UserDefaults.standard.removeObject(forKey: key)
    }
}
