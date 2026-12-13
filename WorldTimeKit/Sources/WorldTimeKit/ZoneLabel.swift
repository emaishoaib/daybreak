import Foundation

extension TimeZone {
    /// The zone's abbreviation followed by its UTC offset, such as "EST · UTC-5", or the offset alone when the abbreviation only restates it.
    public func zoneLabel(at date: Date) -> String {
        let offset = utcOffset(at: date)
        guard let abbreviation = abbreviation(for: date), !Self.namesOnlyAnOffset(abbreviation) else { return offset }
        return "\(abbreviation) · \(offset)"
    }

    /// The zone's offset from UTC on the given date, such as "UTC+5" or "UTC+5:30".
    public func utcOffset(at date: Date) -> String {
        let minutes = secondsFromGMT(for: date) / 60
        let sign = minutes < 0 ? "-" : "+"
        let hours = abs(minutes) / 60
        let remainder = abs(minutes) % 60
        guard remainder != 0 else { return "UTC\(sign)\(hours)" }
        return "UTC\(sign)\(hours):\(remainder < 10 ? "0" : "")\(remainder)"
    }

    private static func namesOnlyAnOffset(_ abbreviation: String) -> Bool {
        abbreviation == "UTC" || abbreviation.hasPrefix("GMT+") || abbreviation.hasPrefix("GMT-")
    }
}
