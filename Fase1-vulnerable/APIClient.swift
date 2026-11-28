//
//  APIClient.swift
//  BibliotecaSegura
//
//  Created by Desiderio Ortegon morton on 27/11/26.
//

import Foundation

final class APIClient {
    static let shared = APIClient()

    // Fase 1: sesión que acepta cualquier certificado.
    // En la Fase 3 se sustituye por PinnedSessionDelegate (sección 6.2).
    private lazy var session: URLSession = {
        URLSession(configuration: .default,
                   delegate: InsecureSessionDelegate(),
                   delegateQueue: nil)
    }()

    private let decoder = JSONDecoder()
    private let encoder = JSONEncoder()

    func login(email: String, password: String) async throws -> LoginResponse {
        var request = URLRequest(url: APIConfig.url("login"))
        request.httpMethod = "POST"
        request.setValue("application/json", forHTTPHeaderField: "Content-Type")
        request.httpBody = try encoder.encode(LoginRequest(email: email, password: password))

        let (data, response) = try await session.data(for: request)
        try validate(response, data: data)
        return try decoder.decode(LoginResponse.self, from: data)
    }

    func perfil(token: String) async throws -> Perfil {
        var request = URLRequest(url: APIConfig.url("perfil"))
        request.setValue("Bearer \(token)", forHTTPHeaderField: "Authorization")

        let (data, response) = try await session.data(for: request)
        try validate(response, data: data)
        return try decoder.decode(Perfil.self, from: data)
    }

    func libros(token: String) async throws -> [Libro] {
        var request = URLRequest(url: APIConfig.url("libros"))
        request.setValue("Bearer \(token)", forHTTPHeaderField: "Authorization")

        let (data, response) = try await session.data(for: request)
        try validate(response, data: data)
        return try decoder.decode([Libro].self, from: data)
    }

    private func validate(_ response: URLResponse, data: Data) throws {
        guard let http = response as? HTTPURLResponse else { return }
        guard (200...299).contains(http.statusCode) else {
            let message = (try? decoder.decode(APIError.self, from: data))?.error ?? "desconocido"
            throw APIClientError.badResponse(http.statusCode, message)
        }
    }
}
