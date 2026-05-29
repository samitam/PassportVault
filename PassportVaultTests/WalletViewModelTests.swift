//
//  Test.swift
//  PassportVaultTests
//
//  Created by samita mandwe on 5/29/26.
//
import XCTest
@testable import PassportVault

@MainActor
final class WalletViewModelTests: XCTestCase {

    var viewModel: WalletViewModel!
    var repository: MockTravelDocumentRepository!

    override func setUp() {
        super.setUp()

        repository = MockTravelDocumentRepository()

        viewModel = WalletViewModel(
            repository: repository
        )
    }

    override func tearDown() {
        viewModel = nil
        repository = nil

        super.tearDown()
    }

    func test_loadDocuments_shouldReturnMockData() async {

        await viewModel.loadDocuments()

        XCTAssertFalse(viewModel.documents.isEmpty)

        XCTAssertEqual(
            viewModel.documents.first?.holderName,
            "John Doe"
        )
    }
}
