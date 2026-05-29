//
//  Test2.swift
//  PassportVaultTests
//
//  Created by samita mandwe on 5/29/26.
//

import XCTest
@testable import PassportVault

final class OCRServiceTests: XCTestCase {

    var service: OCRService!

    override func setUp() {
        super.setUp()
        service = OCRService()
    }

    override func tearDown() {
        service = nil
        super.tearDown()
    }

    func test_serviceExists() {
        XCTAssertNotNil(service)
    }
}
