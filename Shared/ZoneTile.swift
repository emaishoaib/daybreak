import SwiftUI
import WorldTimeKit

struct ZoneTile: View {
    let place: Place
    let date: Date
    var isInMenuBar = false
    var onToggleMenuBar: (() -> Void)?

    var body: some View {
        let home = Here.shared.timeZone

        VStack(alignment: .leading, spacing: 1) {
            HStack(spacing: RowLayout.subtitleSpacing) {
                #if os(macOS)
                MenuBarPin(isPinned: isInMenuBar) {
                    onToggleMenuBar?()
                }
                #endif
                Text(place.name)
                    .lineLimit(1)
                Spacer(minLength: 0)
                if place.dayDifference(from: home, at: date) != 0 {
                    DayChip(text: place.dayText(at: date))
                }
            }
            HStack(spacing: RowLayout.subtitleSpacing) {
                HStack(spacing: RowLayout.subtitleSpacing) {
                    DaylightIcon(daylight: place.daylight(at: date))
                        .frame(width: RowLayout.leadingWidth)
                    Text(place.offsetText(from: home, at: date))
                        .foregroundStyle(.secondary)
                }
                .font(.caption)
                .frame(maxWidth: .infinity, alignment: .leading)
                RowTime(text: place.timeText(at: date))
            }
            .lineLimit(1)
        }
    }
}
