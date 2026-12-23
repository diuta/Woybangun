import SwiftUI

struct LightButtons: View {
    @State private var result = ""
    @State private var isSending = false

    var body: some View {
        VStack(spacing: 10) {
            HStack(spacing: 10) {
                button("Light on") { await LightController.shared.setBrightness(255) }
                button("Light off") { await LightController.shared.turnOff() }
            }

            Text(result)
                .font(Theme.readout)
                .foregroundStyle(Theme.muted)
                .frame(height: 14)
        }
    }

    private func button(_ title: String, action: @escaping () async -> String) -> some View {
        Button {
            isSending = true
            result = "sending…"
            Task {
                result = await action()
                isSending = false
            }
        } label: {
            Text(title)
                .font(Theme.label)
                .tracking(1.4)
                .textCase(.uppercase)
                .foregroundStyle(Theme.ink)
                .frame(maxWidth: .infinity)
                .padding(.vertical, 13)
                .background(RoundedRectangle(cornerRadius: 3).stroke(Theme.line, lineWidth: 1))
                .contentShape(Rectangle())
        }
        .buttonStyle(.plain)
        .disabled(isSending)
        .opacity(isSending ? 0.4 : 1)
    }
}
