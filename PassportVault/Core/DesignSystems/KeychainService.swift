//
//  KeychainService.swift
//  PassportVault
//
//  Created by samita mandwe on 5/28/26.
//

import Security
import Foundation

final class KeychainService {

    func save(key: String, data: Data) {

        let query: [String: Any] = [
            kSecClass as String: kSecClassGenericPassword,
            kSecAttrAccount as String: key,
            kSecValueData as String: data
        ]

        SecItemDelete(query as CFDictionary)
        SecItemAdd(query as CFDictionary, nil)
    }
}
