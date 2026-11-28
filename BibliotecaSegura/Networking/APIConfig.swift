//
//  APIConfig.swift
//  BibliotecaSegura
//
//  Created by Desiderio Ortegon morton on 27/11/26.
//

import Foundation

enum APIConfig {
    // IP de la VM del laboratorio de backend.
    static let baseURL = URL(string: "https://10.14.255.78")!

    static func url(_ path: String) -> URL {
        baseURL.appendingPathComponent(path)
    }
}
