//
//  AuthenticationViewModel.swift
//  PassportVault
//
//  Created by samita mandwe on 5/28/26.
//

import Foundation
import LocalAuthentication
import Combine

final class AuthenticationViewModel: ObservableObject {
    @Published var isAuthenticated = false

    func authenticate() {
        let context = LAContext()
        var error: NSError?

        if context.canEvaluatePolicy(.deviceOwnerAuthenticationWithBiometrics, error: &error) {
            let reason = "Unlock PassportVault"

            context.evaluatePolicy(.deviceOwnerAuthenticationWithBiometrics,
                                   localizedReason: reason) { success, _ in
                DispatchQueue.main.async {
                    self.isAuthenticated = success
                }
            }
        }
    }
}
