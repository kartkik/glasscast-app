//
//  Configuration.swift
//  Glasscast
//
//  Created by LoreMine on 20/01/26.
//

import Foundation

enum AppConfig {
    enum Error: Swift.Error {
        case missingKey, invalidValue
    }

    static func value<T>(for key: String) throws -> T where T: LosslessStringConvertible {
        if let object = Bundle.main.object(forInfoDictionaryKey: key) {
            let stringValue = "\(object)"
            print("🔍 AppConfig: Key '\(key)' found with value '\(stringValue)'")
            
            if stringValue.isEmpty || stringValue.contains("$(") {
                print("⚠️ Warning: Key '\(key)' seems not to be substituted by .xcconfig. Check Project > Info > Configurations.")
            }
        }
        
        guard let object = Bundle.main.object(forInfoDictionaryKey: key) else {
            print("❌ Error: Missing key '\(key)' in Info.plist.")
            throw Error.missingKey
        }

        switch object {
        case let value as T:
            return value
        case let string as String:
            let trimmed = string.trimmingCharacters(in: .whitespacesAndNewlines)
                                .trimmingCharacters(in: CharacterSet(charactersIn: "\""))
            guard let value = T(trimmed) else { fallthrough }
            return value
        default:
            throw Error.invalidValue
        }
    }
}
