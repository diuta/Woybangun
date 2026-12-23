import Foundation

/// Tries to start the light a few times. The ramp gets shorter with every try, so it still ends at the alarm.
func retryRamp(
    until end: Date,
    tries: Int = 3,
    pause: Duration = .seconds(5),
    send: (Int) async -> String
) async -> String {
    var result = "not started"
    for attempt in 1...tries {
        let seconds = Int(end.timeIntervalSinceNow)
        guard seconds > 0, !Task.isCancelled else { break }

        result = await send(seconds)
        if result == "sent" || attempt == tries { break }
        try? await Task.sleep(for: pause)
    }
    return result
}
