//
//  LibrosView.swift
//  BibliotecaSegura
//
//  Created by Desiderio Ortegon morton on 27/11/26.
//

import SwiftUI

struct LibrosView: View {
    @State private var libros: [Libro] = []
    @State private var errorMessage: String?
    @State private var isLoading = true

    var body: some View {
        List {
            if let errorMessage {
                Text(errorMessage).foregroundColor(.red)
            }
            ForEach(libros) { libro in
                VStack(alignment: .leading) {
                    Text(libro.titulo).bold()
                    Text(libro.autor).font(.subheadline).foregroundColor(.secondary)
                }
            }
        }
        .navigationTitle("Libros")
        .toolbar {
            ToolbarItem(placement: .navigationBarTrailing) {
                NavigationLink("Perfil") { PerfilView() }
            }
        }
        .task { await load() }
        .overlay {
            if isLoading { ProgressView() }
        }
    }

    private func load() async {
        isLoading = true
        defer { isLoading = false }
        guard let token = TokenStore.load() else {
            errorMessage = "No hay sesión activa."
            return
        }
        do {
            libros = try await APIClient.shared.libros(token: token)
        } catch {
            errorMessage = error.localizedDescription
        }
    }
}
