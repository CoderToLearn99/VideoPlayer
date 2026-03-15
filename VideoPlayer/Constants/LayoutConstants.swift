//
//  LayoutConstants.swift
//  VideoPlayer
//
//  Created by Kaveri Patil on 14/03/26.
//
import Foundation

enum Padding: CGFloat, CaseIterable {
    case small = 4
    case medium = 8
    case large = 12
    case extraLarge = 50
}

struct LayoutConstants {
    
    private static var paddingCache: [Padding: CGFloat] = Dictionary(uniqueKeysWithValues: Padding.allCases.map { ($0, $0.rawValue) })
    
    static func getPadding(for padding: Padding, multiplier: CGFloat = 1.0) -> CGFloat {
        let value = paddingCache[padding] ?? padding.rawValue
        return value * multiplier
    }
}
