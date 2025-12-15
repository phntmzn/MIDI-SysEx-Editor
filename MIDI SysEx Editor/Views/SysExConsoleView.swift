

import SwiftUI

struct SysExConsoleView: View {

    @State private var sysExMessages: [SysExMessage] = []
    @State private var newPayload: String = ""
    private let tools = SysExTools()

    var body: some View {
        VStack(spacing: 20) {
            Text("SysEx Console")
                .font(.largeTitle)
                .bold()
                .padding()

            HStack {
                TextField("Enter payload (hex, e.g., 01 02 03)", text: $newPayload)
                    .textFieldStyle(RoundedBorderTextFieldStyle())
                    .padding()

                Button("Add SysEx") {
                    let payloadBytes = Formatter.hexStringToBytes(newPayload)
                    if !payloadBytes.isEmpty {
                        let message = SysExMessage(manufacturerId: 0x7D, payload: payloadBytes)
                        sysExMessages.append(message)
                        Logger.logSysEx(message)
                        newPayload = ""
                    }
                }
                .padding()
                .background(Color.blue)
                .foregroundColor(.white)
                .cornerRadius(8)
            }

            List(sysExMessages) { message in
                Text(Formatter.formatMessage(message.fullMessage))
            }

            Spacer()
        }
        .padding()
    }
}

struct SysExConsoleView_Previews: PreviewProvider {
    static var previews: some View {
        SysExConsoleView()
    }
}