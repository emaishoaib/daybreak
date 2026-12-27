import SwiftUI
import WorldTimeKit

struct OneLineHereRow: View {
    let date: Date

    @State private var here = Here.shared

    var body: some View {
        HStack(spacing: RowLayout.columnSpacing) {
            Image(systemName: "location.fill")
                .foregroundStyle(.blue)
                .frame(width: RowLayout.leadingWidth)
            HStack(spacing: RowLayout.columnSpacing) {
                Text(here.country ?? here.timeZone.identifier)
                    .lineLimit(1)
                Text("You're here")
                    .font(.caption)
                    .foregroundStyle(.blue)
                    .fixedSize()
            }
            .frame(maxWidth: .infinity, alignment: .leading)
            RowTime(text: here.place.timeText(at: date))
        }
        .help(here.timeZone.zoneLabel(at: date))
    }
}
