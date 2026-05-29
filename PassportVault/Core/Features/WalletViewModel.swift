//
//  WalletViewModel.swift
//  PassportVault
//
//  Created by samita mandwe on 5/28/26.
//

import Foundation
import SwiftUI
import Combine

@MainActor
final class WalletViewModel: ObservableObject {

    @Published var documents: [TravelDocument] = []
    @Published var isLoading = false
    @Published var errorMessage: String?

    private let repository: TravelDocumentRepositoryProtocol

    init(repository: TravelDocumentRepositoryProtocol) {
        self.repository = repository
    }

    func loadDocuments() async {
        isLoading = true

        do {
            documents = try await repository.fetchDocuments()
        } catch {
            errorMessage = error.localizedDescription
        }

        isLoading = false
    }
}
