import SwiftUI
import WorldTimeKit

struct ZoneRow: View {
    let place: Place
    let date: Date
    var isInMenuBar = false
    var onToggleMenuBar: (() -> Void)?

    var body: some View {
        let home = Here.shared.timeZone

        HStack(spacing: RowLayout.columnSpacing) {
            #if os(macOS)
            MenuBarPin(isPinned: isInMenuBar) {
                onToggleMenuBar?()
            }
            #endif
            VStack(alignment: .leading, spacing: 1) {
                Text(place.name)
                    .lineLimit(1)
                HStack(spacing: RowLayout.subtitleSpacing) {
                    DaylightIcon(daylight: place.daylight(at: date))
                    Text("\(Text(place.offsetText(from: home, at: date)).foregroundStyle(.secondary)) \(Text("· \(place.timeZone.zoneLabel(at: date))").foregroundStyle(.tertiary))")
                }
                .font(.caption)
                .lineLimit(1)
            }
            .frame(maxWidth: .infinity, alignment: .leading)
            if place.dayDifference(from: home, at: date) != 0 {
                DayChip(text: place.dayText(at: date))
            }
            RowTime(text: place.timeText(at: date))
        }
        .padding(.vertical, 2)
    }
}
