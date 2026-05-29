//
//  PassportVaultTests.swift
//  PassportVaultTests
//
//  Created by samita mandwe on 5/29/26.
//

import XCTest
@testable import PassportVault

final class AuthenticationViewModelTests: XCTestCase {

    var viewModel: AuthenticationViewModel!

    override func setUp() {
        super.setUp()
        viewModel = AuthenticationViewModel()
    }

    override func tearDown() {
        viewModel = nil
        super.tearDown()
    }

    func test_initialState_shouldBeFalse() {
        XCTAssertFalse(viewModel.isAuthenticated)
    }
}
