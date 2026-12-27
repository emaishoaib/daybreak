import SwiftUI
import WorldTimeKit

struct ZoneTiles: View {
    private static let columnCount = 2
    private static let spacing: CGFloat = 6
    private static let layout = ZoneListLayout.twoColumns

    let zones: ZoneList
    let places: [Place]
    let date: Date
    let onSelect: (Place) -> Void

    var body: some View {
        ScrollView {
            LazyVGrid(columns: Array(repeating: GridItem(spacing: Self.spacing), count: Self.columnCount), spacing: Self.spacing) {
                HereTile(date: date)
                    .tileBackground(.blue.opacity(0.12))
                    .help(Here.shared.timeZone.zoneLabel(at: date))
                    .onTapGesture { onSelect(Here.shared.place) }
                ForEach(places) { place in
                    ZoneTile(place: place, date: date, isInMenuBar: zones.isInMenuBar(place)) {
                        zones.toggleMenuBar(place)
                    }
                    .tileBackground(.primary.opacity(0.06))
                    .help(place.timeZone.zoneLabel(at: date))
                    .onTapGesture { onSelect(place) }
                    .contextMenu {
                        Button("Remove", role: .destructive) {
                            zones.remove(place)
                        }
                    }
                }
                .reorderable()
            }
            .padding(.horizontal, Self.spacing)
            .reorderContainer(for: Place.self) { difference in
                switch difference.destination.position {
                case .before(let nextID): zones.move(difference.sources, before: nextID)
                case .end: zones.move(difference.sources, before: firstHiddenID)
                }
            }
        }
        .scrollBounceBehavior(.basedOnSize)
        .scrollIndicators(rowCount > Self.layout.maximumVisibleRows ? .automatic : .never)
        .frame(height: visibleHeight)
    }

    private var firstHiddenID: Place.ID? {
        zones.places.dropFirst(places.count).first?.id
    }

    private var rowCount: Int {
        (places.count + Self.columnCount) / Self.columnCount
    }

    private var visibleHeight: CGFloat {
        let visibleRows = CGFloat(min(rowCount, Self.layout.maximumVisibleRows))
        return visibleRows * Self.layout.rowHeight + (visibleRows - 1) * Self.spacing
    }
}

private extension View {
    func tileBackground(_ colour: some ShapeStyle) -> some View {
        padding(.horizontal, 8)
            .frame(maxWidth: .infinity)
            .frame(height: ZoneListLayout.twoColumns.rowHeight)
            .background(colour, in: RoundedRectangle(cornerRadius: 8))
            .contentShape(Rectangle())
    }
}
