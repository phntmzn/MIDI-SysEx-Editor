import Foundation

/// MIDIDevice
/// Represents a MIDI device with basic information
struct MIDIDevice: Identifiable {
    let id = UUID()
    var name: String
    var manufacturer: String
    var portType: PortType

    enum PortType {
        case input
        case output
    }
}

// Example usage
let keyboard = MIDIDevice(name: "Keyboard 1", manufacturer: "Acme Instruments", portType: .input)
print("Device: \(keyboard.name), Type: \(keyboard.portType)")
