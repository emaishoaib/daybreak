import Foundation

public enum TimeZoneSearch {
    private static let resultLimit = 5
    private static let replacedIdentifiers = ["UTC": "Etc/UTC"]

    public static func places(matching query: String, locale: Locale = .current, at date: Date = .now) -> [Place] {
        let query = query.trimmingCharacters(in: .whitespaces)
        guard !query.isEmpty else { return [] }
        let searchedOffset = utcOffsetSeconds(in: query, at: date)
        let matches = TimeZone.abbreviationDictionary.compactMap { abbreviation, listedIdentifier -> (rank: Int, place: Place)? in
            let identifier = replacedIdentifiers[listedIdentifier] ?? listedIdentifier
            guard let timeZone = TimeZone(identifier: identifier), let name = name(of: timeZone, locale: locale) else { return nil }
            let rank: Int? = if let searchedOffset {
                timeZone.secondsFromGMT(for: date) == searchedOffset ? 0 : nil
            } else {
                rank(of: query, abbreviation: abbreviation, name: name)
            }
            guard let rank else { return nil }
            return (rank, Place(name: name, timeZoneIdentifier: identifier, coordinate: nil))
        }
        var seen = Set<String>()
        return Array(
            matches
                .sorted { ($0.rank, $0.place.name) < ($1.rank, $1.place.name) }
                .map(\.place)
                .filter { seen.insert($0.id).inserted }
                .prefix(resultLimit)
        )
    }

    private static func name(of timeZone: TimeZone, locale: Locale) -> String? {
        let generic = timeZone.localizedName(for: .generic, locale: locale)
        guard let generic, generic.contains(where: \.isNumber) else { return generic }
        return timeZone.localizedName(for: .standard, locale: locale) ?? generic
    }

    /// The offset from UTC in seconds that a query like "UTC+2", "utc + 2", "GMT+5:30" or "EST + 2" names on the given date, or nil when the query names no offset.
    private static func utcOffsetSeconds(in query: String, at date: Date) -> Int? {
        guard let match = query.wholeMatch(of: /([A-Za-z]{2,5})\s*([+\-−])\s*(\d{1,2})(?::?(\d{2}))?/),
              let startingZone = TimeZone(abbreviation: match.1.uppercased()),
              let hours = Int(match.3) else { return nil }
        let minutes = match.4.flatMap { Int($0) } ?? 0
        let seconds = hours * 3600 + minutes * 60
        return startingZone.secondsFromGMT(for: date) + (match.2 == "+" ? seconds : -seconds)
    }

    private static func rank(of query: String, abbreviation: String, name: String) -> Int? {
        if abbreviation.caseInsensitiveCompare(query) == .orderedSame { return 0 }
        if abbreviation.lowercased().hasPrefix(query.lowercased()) { return 1 }
        if name.range(of: query, options: [.caseInsensitive, .diacriticInsensitive]) != nil { return 2 }
        return nil
    }
}
