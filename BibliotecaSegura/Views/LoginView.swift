//
//  LoginView.swift
//  BibliotecaSegura
//
//  Created by Desiderio Ortegon morton on 27/11/26.
//

import SwiftUI

struct LoginView: View {
    @State private var email = "alumno@tec.mx"
    @State private var password = ""
    @State private var errorMessage: String?
    @State private var isLoading = false
    @State private var isLoggedIn = false

    var body: some View {
        NavigationStack {
            Form {
                Section("Credenciales") {
                    TextField("Email", text: $email)
                        .textInputAutocapitalization(.never)
                        .keyboardType(.emailAddress)
                    SecureField("Contraseña", text: $password)
                }

                if let errorMessage {
                    Text(errorMessage).foregroundColor(.red)
                }

                Button {
                    Task { await login() }
                } label: {
                    if isLoading {
                        ProgressView()
                    } else {
                        Text("Iniciar sesión")
                    }
                }
                .disabled(isLoading)
            }
            .navigationTitle("Biblioteca Segura")
            .navigationDestination(isPresented: $isLoggedIn) {
                LibrosView()
            }
        }
    }

    private func login() async {
        isLoading = true
        errorMessage = nil
        defer { isLoading = false }
        do {
            let resp = try await APIClient.shared.login(email: email, password: password)
            // Fase 1: InsecureTokenStore.save(resp.token)
            // Fase 3: KeychainTokenStore.save(resp.token)
            TokenStore.save(resp.token)
            isLoggedIn = true
        } catch {
            errorMessage = error.localizedDescription
        }
    }
}
