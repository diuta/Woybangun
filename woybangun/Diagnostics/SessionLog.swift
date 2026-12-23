//
//  SessionLog.swift
//  woybangun
//
//  Created by Dimas Putra on 09/09/26.
//

import Foundation
import OSLog

/// What happened during the night. Read it in the Console app on a Mac.
enum SessionLog {
    private static let logger = Logger(subsystem: "com.diuta.woybangun", category: "sleep")

    private static let formatter: DateFormatter = {
        let formatter = DateFormatter()
        formatter.dateFormat = "HH:mm:ss"
        return formatter
    }()

    static func write(_ message: String) {
        logger.notice("\(message, privacy: .public)")
    }

    static func time(_ date: Date) -> String { formatter.string(from: date) }
}
