import CoreGraphics

enum ZoneListLayout: String, CaseIterable {
    static let key = "zoneListLayout"

    case compact
    case twoColumns

    var name: String {
        switch self {
        case .compact: "Compact"
        case .twoColumns: "Two columns"
        }
    }

    var rowHeight: CGFloat {
        switch self {
        case .compact: 36
        case .twoColumns: 50
        }
    }

    var maximumVisibleRows: Int {
        switch self {
        case .compact: 12
        case .twoColumns: 7
        }
    }
}
