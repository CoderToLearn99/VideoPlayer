//
//  String+Extensions.swift
//  VideoPlayer
//
//  Created by Kaveri Patil on 14/03/26.
//

import Foundation

extension String {
    nonisolated var localized: String {
        NSLocalizedString(self, comment: "")
    }
}

extension String {
    nonisolated var valueFromInfoPlist: String {
        guard let value = Bundle.main.object(forInfoDictionaryKey: self) as? String else {
            fatalError("Missing or invalid Info.plist value for key: \(self)")
        }
        
        return value
    }
}

