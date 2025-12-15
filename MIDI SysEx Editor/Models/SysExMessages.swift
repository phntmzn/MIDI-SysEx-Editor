import Foundation

/// SysExMessage
/// Represents a System Exclusive MIDI message with manufacturer ID and payload
struct SysExMessage: Identifiable {
    let id = UUID()
    var manufacturerId: UInt8
    var payload: [UInt8]
    var timestamp: Date = Date()

    /// Full message including start (0xF0) and end (0xF7) bytes
    var fullMessage: [UInt8] {
        return [0xF0] + [manufacturerId] + payload + [0xF7]
    }

    /// Validate if the SysEx message is correctly formatted
    var isValid: Bool {
        return fullMessage.first == 0xF0 && fullMessage.last == 0xF7
    }
}

// Example usage
let message = SysExMessage(manufacturerId: 0x7D, payload: [0x01, 0x02, 0x03])
print("Full SysEx: \(message.fullMessage.map { String(format: "0x%02X", $0) }.joined(separator: " "))")
print("Valid? \(message.isValid)")
