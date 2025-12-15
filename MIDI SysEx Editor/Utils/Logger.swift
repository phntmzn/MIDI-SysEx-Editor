

import Foundation

/// Logger
/// Utility for logging messages, SysEx events, and device actions in MIDISysExEditor
struct Logger {

    /// Log a general message
    static func log(_ message: String) {
        print("[MIDISysExEditor] \(message)")
    }

    /// Log a SysEx message
    static func logSysEx(_ message: SysExMessage) {
        print("[MIDISysExEditor] SysEx: \(Formatter.bytesToHexString(message.fullMessage))")
    }

    /// Log a MIDI device action
    static func logDevice(_ device: MIDIDevice, action: String) {
        print("[MIDISysExEditor] Device: \(device.name) (\(device.portType)) - Action: \(action)")
    }
}

// Example usage
Logger.log("Logger initialized")
let message = SysExMessage(manufacturerId: 0x7D, payload: [0x01, 0x02, 0x03])
Logger.logSysEx(message)
let device = MIDIDevice(name: "Keyboard 1", manufacturer: "Acme", portType: .input)
Logger.logDevice(device, action: "Connected")