//
//  PinnedSessionDelegate.swift
//  BibliotecaSegura
//
//  Created by Desiderio Ortegon morton on 27/11/26.
//

import Foundation
import CryptoKit

/// Valida el certificado del servidor contra una copia local de la CA
/// (Resources/ca.cer) en vez de confiar en el almacén de certificados
/// del sistema. Reemplaza a InsecureSessionDelegate de la Fase 1.
nonisolated final class PinnedSessionDelegate: NSObject, URLSessionDelegate {

    private let pinnedCertData: Data = {
        guard let url = Bundle.main.url(forResource: "ca", withExtension: "cer"),
              let data = try? Data(contentsOf: url) else {
            fatalError("No se encontró ca.cer en el bundle de la app.")
        }
        return data
    }()

    func urlSession(
        _ session: URLSession,
        didReceive challenge: URLAuthenticationChallenge,
        completionHandler: @escaping (URLSession.AuthChallengeDisposition, URLCredential?) -> Void
    ) {
        guard challenge.protectionSpace.authenticationMethod == NSURLAuthenticationMethodServerTrust,
              let serverTrust = challenge.protectionSpace.serverTrust else {
            completionHandler(.performDefaultHandling, nil)
            return
        }

        // 1) Evalúa la cadena normalmente, anclándola a nuestra CA local.
        let policy = SecPolicyCreateSSL(true, challenge.protectionSpace.host as CFString)
        SecTrustSetPolicies(serverTrust, policy)

        guard let caCertificate = SecCertificateCreateWithData(nil, pinnedCertData as CFData) else {
            completionHandler(.cancelAuthenticationChallenge, nil)
            return
        }
        SecTrustSetAnchorCertificates(serverTrust, [caCertificate] as CFArray)
        SecTrustSetAnchorCertificatesOnly(serverTrust, true)

        var error: CFError?
        let isTrusted = SecTrustEvaluateWithError(serverTrust, &error)

        if isTrusted {
            completionHandler(.useCredential, URLCredential(trust: serverTrust))
        } else {
            // El certificado no fue emitido por nuestra CA: se rechaza la conexión.
            completionHandler(.cancelAuthenticationChallenge, nil)
        }
    }
}
