//
//  TravelDocument.swift
//  PassportVault
//
//  Created by samita mandwe on 5/28/26.
//

import Foundation

struct TravelDocument: Identifiable, Codable, Hashable {
    let id: UUID
    let type: DocumentType
    let holderName: String
    let documentNumber: String
    let nationality: String
    let expirationDate: Date
    let issueDate: Date
    let createdAt: Date
}

enum DocumentType: String, Codable {
    case passport
    case visa
    case boardingPass
}
