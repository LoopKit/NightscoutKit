//
//  JSONSerialization.swift
//  NightscoutKit
//

import Foundation

extension JSONSerialization {
    /// Like `data(withJSONObject:)`, but writes each floating-point number in its shortest form (0.15, not 0.14999999999999999).
    static func uploadData(withJSONObject object: Any) throws -> Data {
        try data(withJSONObject: shortestNumbers(object), options: [])
    }

    static func shortestNumbers(_ value: Any) -> Any {
        switch value {
        case let dictionary as [String: Any]:
            return dictionary.mapValues(shortestNumbers)
        case let array as [Any]:
            return array.map(shortestNumbers)
        case let number as NSNumber where CFGetTypeID(number) != CFBooleanGetTypeID() && CFNumberIsFloatType(number):
            let double = number.doubleValue
            guard double.isFinite, let decimal = Decimal(string: double.description) else { return value }
            return decimal as NSDecimalNumber
        default:
            return value
        }
    }
}
