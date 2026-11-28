//
//  KeychainTokenStore.swift
//  BibliotecaSegura
//
//  Created by Desiderio Ortegon morton on 27/11/26.
//

import Foundation
import Security

/// Guarda el token JWT en el Keychain de iOS, cifrado y respaldado
/// por el Secure Enclave del dispositivo cuando está disponible.
/// Reemplaza a InsecureTokenStore de la Fase 1.
enum KeychainTokenStore {
    private static let service = "com.tuequipo.BibliotecaSegura"
    private static let account = "jwt_token"

    static func save(_ token: String) {
        let data = Data(token.utf8)

        let query: [String: Any] = [
            kSecClass as String: kSecClassGenericPassword,
            kSecAttrService as String: service,
            kSecAttrAccount as String: account,
        ]

        // Elimina cualquier valor previo antes de insertar (SecItemAdd falla si ya existe).
        SecItemDelete(query as CFDictionary)

        var newItem = query
        newItem[kSecValueData as String] = data
        newItem[kSecAttrAccessible as String] = kSecAttrAccessibleAfterFirstUnlockThisDeviceOnly

        let status = SecItemAdd(newItem as CFDictionary, nil)
        if status != errSecSuccess {
            assertionFailure("No se pudo guardar el token en Keychain: \(status)")
        }
    }

    static func load() -> String? {
        let query: [String: Any] = [
            kSecClass as String: kSecClassGenericPassword,
            kSecAttrService as String: service,
            kSecAttrAccount as String: account,
            kSecReturnData as String: true,
            kSecMatchLimit as String: kSecMatchLimitOne,
        ]

        var result: AnyObject?
        let status = SecItemCopyMatching(query as CFDictionary, &result)

        guard status == errSecSuccess, let data = result as? Data else { return nil }
        return String(data: data, encoding: .utf8)
    }

    static func clear() {
        let query: [String: Any] = [
            kSecClass as String: kSecClassGenericPassword,
            kSecAttrService as String: service,
            kSecAttrAccount as String: account,
        ]
        SecItemDelete(query as CFDictionary)
    }
}
