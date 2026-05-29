//
//  Test6.swift
//  PassportVaultTests
//
//  Created by samita mandwe on 5/29/26.
//

import XCTest
@testable import PassportVault

final class TravelDocumentTests: XCTestCase {

    func test_travelDocumentInitialization() {

        let doc = TravelDocument(
            id: UUID(),
            type: .passport,
            holderName: "Samita",
            documentNumber: "P1234567",
            nationality: "USA",
            expirationDate: Date(),
            issueDate: Date(),
            createdAt: Date()
        )

        XCTAssertEqual(doc.type, .passport)
        XCTAssertEqual(doc.holderName, "Samita")
        XCTAssertEqual(doc.documentNumber, "P1234567")
    }
}
