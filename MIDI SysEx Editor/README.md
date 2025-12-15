# MIDI SysEx Editor

A SwiftUI application for editing, creating, and managing MIDI System Exclusive (SysEx) messages.

---

## Features

- Create new SysEx messages with custom manufacturer ID and payload
- Edit payload bytes in existing SysEx messages
- Validate proper SysEx message format
- Log and visualize SysEx messages
- Modular architecture: MIDI, Models, Views, Utilities

---

## Project Structure

```
MIDISysExEditor/
├── MIDI/
│   └── SysExTools.swift           # Utilities for creating, editing, and validating SysEx messages
├── Models/
│   ├── SysExMessages.swift        # Data model for SysEx messages
│   └── Device.swift               # Model representing MIDI devices
├── Views/
│   └── SysExConsoleView.swift     # SwiftUI view for visualizing and editing SysEx messages
└── Utilities/
    ├── Formatter.swift            # Helper functions for formatting and converting SysEx messages
    └── Logger.swift               # Logging SysEx events and device actions
```

---

## Usage

### Create a SysEx Message
```swift
let tools = SysExTools()
var message = tools.createSysEx(manufacturerId: 0x7D, payload: [0x01, 0x02, 0x03])
Logger.logSysEx(SysExMessage(manufacturerId: 0x7D, payload: [0x01, 0x02, 0x03]))
```

### Edit a Payload Byte
```swift
tools.editPayload(message: &message, index: 2, newValue: 0xFF)
```

### Validate a Message
```swift
let valid = tools.isValid(message: message)
print("Valid SysEx? \(valid)")
```

### SwiftUI Console View
```swift
SysExConsoleView() // Visual interface to view, create, and edit SysEx messages
```

---

## Roadmap

- Support saving/loading SysEx messages to/from files
- Real-time integration with MIDI devices
- Advanced payload validation and checksum calculation

---

## License

MIT License

A modular SwiftUI editor for MIDI System Exclusive messages.
