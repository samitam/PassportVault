//
//  TravelDocumentRepositoryProtocol.swift
//  PassportVault
//
//  Created by samita mandwe on 5/28/26.
//

import Foundation

protocol TravelDocumentRepositoryProtocol {
    func fetchDocuments() async throws -> [TravelDocument]
    func saveDocument(_ document: TravelDocument) async throws
    func deleteDocument(id: UUID) async throws
}
