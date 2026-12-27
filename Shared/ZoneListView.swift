import SwiftUI
import WorldTimeKit

struct ZoneListView: View {
    static let collapsedCount = 3
    private static let rowInsets = EdgeInsets(top: 0, leading: 12, bottom: 0, trailing: 12)

    let zones: ZoneList
    let moment: ChosenMoment
    let isExpanded: Bool
    let onSelect: (Place) -> Void

    @AppStorage(ZoneListLayout.key) private var layout = ZoneListLayout.twoLines

    var body: some View {
        let places = isExpanded ? zones.places : Array(zones.places.prefix(Self.collapsedCount))

        TimelineView(.everyMinute) { context in
            let date = moment.date(at: context.date)

            switch layout {
            case .twoLines:
                list(of: places, here: HereRow(date: date)) { place in
                    ZoneRow(place: place, date: date, isInMenuBar: zones.isInMenuBar(place)) {
                        zones.toggleMenuBar(place)
                    }
                }
            case .oneLine:
                list(of: places, here: OneLineHereRow(date: date)) { place in
                    OneLineZoneRow(place: place, date: date, isInMenuBar: zones.isInMenuBar(place)) {
                        zones.toggleMenuBar(place)
                    }
                }
            case .twoColumns:
                ZoneTiles(zones: zones, places: places, date: date, onSelect: onSelect)
            }
        }
    }

    private func list(of places: [Place], here: some View, row: @escaping (Place) -> some View) -> some View {
        List {
            here
                .frame(height: layout.rowHeight)
                .contentShape(Rectangle())
                .onTapGesture { onSelect(Here.shared.place) }
                .listRowInsets(Self.rowInsets)
                .listRowBackground(
                    RoundedRectangle(cornerRadius: 8)
                        .fill(.blue.opacity(0.12))
                        .padding(.horizontal, 6)
                )
                .listRowSeparator(.hidden)
            ForEach(places) { place in
                row(place)
                    .frame(height: layout.rowHeight)
                    .listRowInsets(Self.rowInsets)
                    .listRowBackground(Color.clear)
                    .contentShape(Rectangle())
                    .onTapGesture { onSelect(place) }
                    .contextMenu {
                        Button("Remove", role: .destructive) {
                            zones.remove(place)
                        }
                    }
            }
            .onMove { zones.move(fromOffsets: $0, toOffset: $1) }
            .onDelete { zones.remove(atOffsets: $0) }
        }
        .listStyle(.plain)
        .scrollContentBackground(.hidden)
        .frame(height: CGFloat(min(places.count + 1, layout.maximumVisibleRows)) * layout.rowHeight)
    }
}
