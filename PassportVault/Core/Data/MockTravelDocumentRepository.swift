//
//  Untitled.swift
//  PassportVault
//
//  Created by samita mandwe on 5/29/26.
//

import Foundation

final class MockTravelDocumentRepository: TravelDocumentRepositoryProtocol {

    func fetchDocuments() async throws -> [TravelDocument] {

        return [
            TravelDocument(
                id: UUID(),
                type: .passport,
                holderName: "John Doe",
                documentNumber: "X1234567",
                nationality: "United States",
                expirationDate: Date().addingTimeInterval(60 * 60 * 24 * 365),
                issueDate: Date(),
                createdAt: Date()
            )
        ]
    }

    func saveDocument(_ document: TravelDocument) async throws {

    }

    func deleteDocument(id: UUID) async throws {

    }
}
