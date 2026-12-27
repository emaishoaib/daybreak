import Foundation
import WorldTimeKit

extension Place {
    func timeText(at date: Date) -> String {
        date.formatted(.dateTime.hour().minute(), in: timeZone)
    }

    func dayText(at date: Date) -> String {
        date.formatted(.dateTime.weekday(.abbreviated).day(), in: timeZone)
    }

    func offsetText(from home: TimeZone, at date: Date) -> String {
        let minutes = Int(offset(from: home, at: date) / 60)
        guard minutes != 0 else { return "Same time" }
        let sign = minutes > 0 ? "+" : "-"
        let hours = abs(minutes) / 60
        let remainder = abs(minutes) % 60
        return remainder == 0 ? "\(sign)\(hours)h" : "\(sign)\(hours)h \(remainder)m"
    }
}

extension Date {
    func formatted(_ style: FormatStyle, in timeZone: TimeZone) -> String {
        var style = style
        style.timeZone = timeZone
        return formatted(style)
    }
}
