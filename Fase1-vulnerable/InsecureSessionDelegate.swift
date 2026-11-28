//
//  InsecureSessionDelegate.swift
//  BibliotecaSegura
//
//  Created by Desiderio Ortegon morton on 27/11/26.
//

import Foundation

/// ADVERTENCIA: este delegado es deliberadamente inseguro.
/// Acepta CUALQUIER certificado TLS, sin importar quién lo firmó.
/// Es el equivalente a usar "curl -k". Se usa solo en la Fase 1
/// para poder demostrar el ataque de intercepción (Fase 2, Ataque 1).
/// NUNCA debe llegar a una versión de producción.
nonisolated final class InsecureSessionDelegate: NSObject, URLSessionDelegate {
    func urlSession(
        _ session: URLSession,
        didReceive challenge: URLAuthenticationChallenge,
        completionHandler: @escaping (URLSession.AuthChallengeDisposition, URLCredential?) -> Void
    ) {
        guard let serverTrust = challenge.protectionSpace.serverTrust else {
            completionHandler(.performDefaultHandling, nil)
            return
        }
        // Acepta el certificado sin validarlo. INSEGURO A PROPÓSITO.
        completionHandler(.useCredential, URLCredential(trust: serverTrust))
    }
}
