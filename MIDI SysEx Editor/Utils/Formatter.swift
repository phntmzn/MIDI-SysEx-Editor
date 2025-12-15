

import Foundation

/// Formatter
/// Helper functions for formatting and converting SysEx messages
struct Formatter {

    /// Convert an array of UInt8 to a hexadecimal string
    static func bytesToHexString(_ bytes: [UInt8]) -> String {
        return bytes.map { String(format: "0x%02X", $0) }.joined(separator: " ")
    }

    /// Convert a hexadecimal string to an array of UInt8
    /// Example: "0xF0 0x7D 0x01 0xF7" -> [0xF0, 0x7D, 0x01, 0xF7]
    static func hexStringToBytes(_ string: String) -> [UInt8] {
        return string
            .split(separator: " ")
            .compactMap { UInt8($0.replacingOccurrences(of: "0x", with: ""), radix: 16) }
    }

    /// Format a SysExMessage into a readable string
    static func formatMessage(_ message: [UInt8]) -> String {
        return "SysEx: " + bytesToHexString(message)
    }
}

// Example usage
let message: [UInt8] = [0xF0, 0x7D, 0x01, 0xF7]
print(Formatter.bytesToHexString(message)) // Output: 0xF0 0x7D 0x01 0xF7
print(Formatter.hexStringToBytes("0xF0 0x7D 0x01 0xF7")) // Output: [240, 125, 1, 247]
print(Formatter.formatMessage(message)) // Output: SysEx: 0xF0 0x7D 0x01 0xF7