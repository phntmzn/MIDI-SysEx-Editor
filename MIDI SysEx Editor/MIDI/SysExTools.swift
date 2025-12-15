

import Foundation

/// SysExTools
/// Utilities for creating, editing, and validating SysEx MIDI messages
final class SysExTools {

    /// Create a new SysEx message
    func createSysEx(manufacturerId: UInt8, payload: [UInt8]) -> [UInt8] {
        var message = [UInt8(0xF0)]
        message.append(manufacturerId)
        message.append(contentsOf: payload)
        message.append(0xF7)
        return message
    }

    /// Validate if a message is a proper SysEx
    func isValid(message: [UInt8]) -> Bool {
        return message.first == 0xF0 && message.last == 0xF7
    }

    /// Edit a payload byte at a given index
    func editPayload(message: inout [UInt8], index: Int, newValue: UInt8) {
        guard index >= 1 && index < message.count - 1 else { return }
        message[index] = newValue
    }
}

// Example usage
let tools = SysExTools()
var message = tools.createSysEx(manufacturerId: 0x7D, payload: [0x01, 0x02, 0x03])
print("Created SysEx: \(message.map { String(format: "0x%02X", $0) })")
tools.editPayload(message: &message, index: 2, newValue: 0xFF)
print("Edited SysEx: \(message.map { String(format: "0x%02X", $0) })")
print("Valid SysEx? \(tools.isValid(message: message))")