import Foundation

@main
enum LightChecks {
    static func main() async {
        var asked: [Int] = []
        let end = Date.now.addingTimeInterval(3600)

        var result = await retryRamp(until: end, pause: .milliseconds(1)) { asked.append($0); return "sent" }
        precondition(result == "sent" && asked.count == 1, "kept going after it worked")
        precondition((3598...3600).contains(asked[0]), "wrong ramp length")

        asked = []
        result = await retryRamp(until: end, pause: .milliseconds(1)) { asked.append($0); return asked.count == 3 ? "sent" : "timed out" }
        precondition(result == "sent" && asked.count == 3, "gave up too early")

        asked = []
        result = await retryRamp(until: end, pause: .milliseconds(1)) { asked.append($0); return "timed out" }
        precondition(result == "timed out" && asked.count == 3, "should stop after three tries")

        asked = []
        _ = await retryRamp(until: .now.addingTimeInterval(4), pause: .seconds(1.1)) { asked.append($0); return "timed out" }
        precondition(asked.count == 3 && asked[0] > asked[2], "ramp length not worked out again")

        asked = []
        _ = await retryRamp(until: .now.addingTimeInterval(-1), pause: .milliseconds(1)) { asked.append($0); return "sent" }
        precondition(asked.isEmpty, "started a ramp after the alarm")

        asked = []
        let ended = Task { await retryRamp(until: end, pause: .seconds(5)) { asked.append($0); return "timed out" } }
        try? await Task.sleep(for: .milliseconds(100))
        ended.cancel()
        _ = await ended.value
        precondition(asked.count == 1, "kept trying after sleep ended")

        print("All checks passed")
    }
}
