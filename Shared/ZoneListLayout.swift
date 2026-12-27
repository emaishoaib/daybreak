import CoreGraphics

enum ZoneListLayout: String, CaseIterable {
    static let key = "zoneListLayout"

    case twoLines
    case oneLine

    var name: String {
        switch self {
        case .twoLines: "Two lines"
        case .oneLine: "One line"
        }
    }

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
