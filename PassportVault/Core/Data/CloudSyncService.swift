//
//  CloudSyncService.swift
//  PassportVault
//
//  Created by samita mandwe on 5/28/26.
//

import Foundation
import CloudKit

final class CloudSyncService {

    private let database = CKContainer.default().privateCloudDatabase

    func upload(document: TravelDocument) async throws {

        let record = CKRecord(recordType: "TravelDocument")

        record["holderName"] = document.holderName
        record["documentNumber"] = document.documentNumber

        try await database.save(record)
    }
}
