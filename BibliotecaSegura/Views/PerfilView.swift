//
//  PerfilView.swift
//  BibliotecaSegura
//
//  Created by Desiderio Ortegon morton on 27/11/26.
//

import SwiftUI

struct PerfilView: View {
    @State private var perfil: Perfil?
    @State private var errorMessage: String?

    var body: some View {
        List {
            if let perfil {
                LabeledContent("ID", value: perfil.id)
                LabeledContent("Rol", value: perfil.rol)
                LabeledContent("Expira", value: Self.formatExp(perfil.exp))
            } else if let errorMessage {
                Text(errorMessage).foregroundColor(.red)
            } else {
                ProgressView()
            }
        }
        .navigationTitle("Perfil")
        .task { await load() }
    }

    private func load() async {
        guard let token = TokenStore.load() else {
            errorMessage = "No hay sesión activa."
            return
        }
        do {
            perfil = try await APIClient.shared.perfil(token: token)
        } catch {
            errorMessage = error.localizedDescription
        }
    }

    private static func formatExp(_ exp: Int) -> String {
        let date = Date(timeIntervalSince1970: TimeInterval(exp))
        let formatter = DateFormatter()
        formatter.dateStyle = .medium
        formatter.timeStyle = .medium
        return formatter.string(from: date)
    }
}
