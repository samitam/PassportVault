//
//  AuthenticationService.swift
//  PassportVault
//
//  Created by samita mandwe on 5/29/26.
//
import LocalAuthentication

protocol AuthenticationServiceProtocol {
    func authenticate() async -> Bool
}

final class AuthenticationService: AuthenticationServiceProtocol {

    func authenticate() async -> Bool {

        let context = LAContext()
        var error: NSError?

        guard context.canEvaluatePolicy(
            .deviceOwnerAuthenticationWithBiometrics,
            error: &error
        ) else {
            return false
        }

        do {
            return try await context.evaluatePolicy(
                .deviceOwnerAuthenticationWithBiometrics,
                localizedReason: "Unlock PassportVault"
            )
        } catch {
            return false
        }
    }
}
