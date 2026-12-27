import SwiftUI
import WorldTimeKit

struct OneLineZoneRow: View {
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
            HStack(spacing: RowLayout.subtitleSpacing) {
                Text(place.name)
                    .lineLimit(1)
                HStack(spacing: RowLayout.subtitleSpacing) {
                    DaylightIcon(daylight: place.daylight(at: date))
                    Text(place.offsetText(from: home, at: date))
                        .foregroundStyle(.secondary)
                }
                .font(.caption)
                .fixedSize()
            }
            .frame(maxWidth: .infinity, alignment: .leading)
            if place.dayDifference(from: home, at: date) != 0 {
                DayChip(text: place.dayText(at: date))
            }
            RowTime(text: place.timeText(at: date))
        }
        .help(place.timeZone.zoneLabel(at: date))
    }
}
