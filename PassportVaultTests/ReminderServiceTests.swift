//
//  Test.swift
//  PassportVaultTests
//
//  Created by samita mandwe on 5/29/26.
//

import XCTest
@testable import PassportVault

final class ReminderServiceTests: XCTestCase {

    var service: ReminderService!

    override func setUp() {
        super.setUp()
        service = ReminderService()
    }

    override func tearDown() {
        service = nil
        super.tearDown()
    }

    func test_serviceInitialization() {
        XCTAssertNotNil(service)
    }
}
