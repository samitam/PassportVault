//
//  TravelDocumentEntity.swift
//  PassportVault
//
//  Created by samita mandwe on 5/28/26.
//
import SwiftData
import Foundation


@Model
final class TravelDocumentEntity {

    @Attribute(.unique)
    var id: UUID

    var type: String
    var holderName: String
    var documentNumber: String
    var nationality: String
    var expirationDate: Date

    init(
        id: UUID,
        type: String,
        holderName: String,
        documentNumber: String,
        nationality: String,
        expirationDate: Date
    ) {
        self.id = id
        self.type = type
        self.holderName = holderName
        self.documentNumber = documentNumber
        self.nationality = nationality
        self.expirationDate = expirationDate
    }
}
