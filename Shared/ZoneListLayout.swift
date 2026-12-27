import CoreGraphics

enum ZoneListLayout: String {
    static let key = "zoneListLayout"

    case twoLines
    case oneLine

    var rowHeight: CGFloat {
        switch self {
        case .twoLines: 36
        case .oneLine: 28
        }
    }

    var maximumVisibleRows: Int {
        switch self {
        case .twoLines: 12
        case .oneLine: 15
        }
    }
}
