//
//  Models.swift
//  BibliotecaSegura
//
//  Created by Desiderio Ortegon morton on 27/11/26.
//

import Foundation

nonisolated struct LoginRequest: Codable {
    let email: String
    let password: String
}

nonisolated struct LoginResponse: Codable {
    let token: String
    let tipo: String
    let expira_en: String
}

nonisolated struct Perfil: Codable {
    let id: String
    let rol: String
    let exp: Int
}

nonisolated struct Libro: Codable, Identifiable {
    var id: String { titulo + autor }
    let titulo: String
    let autor: String
}

nonisolated struct APIError: Codable {
    let error: String
}

nonisolated enum APIClientError: Error, LocalizedError {
    case badResponse(Int, String)
    case decoding
    case network(Error)
    case noToken

    var errorDescription: String? {
        switch self {
        case .badResponse(let code, let message):
            return "Error \(code): \(message)"
        case .decoding:
            return "No se pudo interpretar la respuesta del servidor."
        case .network(let err):
            return "Error de red: \(err.localizedDescription)"
        case .noToken:
            return "No hay una sesión activa."
        }
    }
}
