import CoreGraphics

enum ZoneListLayout: String, CaseIterable {
    static let key = "zoneListLayout"

    case original
    case compact
    case twoColumns

    var name: String {
        switch self {
        case .original: "Original"
        case .compact: "Compact"
        case .twoColumns: "Two columns"
        }
    }

    var rowHeight: CGFloat {
        switch self {
        case .original: 46
        case .compact: 36
        case .twoColumns: 50
        }
    }

    var maximumVisibleRows: Int {
        switch self {
        case .original: 9
        case .compact: 12
        case .twoColumns: 7
        }
    }
}
