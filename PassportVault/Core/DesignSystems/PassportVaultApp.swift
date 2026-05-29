//
//  PassportVaultApp.swift
//  PassportVault
//
//  Created by samita mandwe on 5/28/26.
//

import SwiftUI
import Combine

import SwiftUI

@main
struct PassportVaultApp: App {

    private let repository = MockTravelDocumentRepository()

    var body: some Scene {
        WindowGroup {

            WalletHomeView(
                viewModel: WalletViewModel(
                    repository: repository
                )
            )
        }
    }
}
