import CoreGraphics

enum ZoneListLayout: String, CaseIterable {
    static let key = "zoneListLayout"

    case twoLines
    case twoColumns

    var name: String {
        switch self {
        case .twoLines: "Two lines"
        case .twoColumns: "Two columns"
        }
    }

    var rowHeight: CGFloat {
        switch self {
        case .twoLines: 36
        case .twoColumns: 50
        }
    }

    var maximumVisibleRows: Int {
        switch self {
        case .twoLines: 12
        case .twoColumns: 7
        }
    }
}
