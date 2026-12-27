import SwiftUI
import WorldTimeKit

struct HereRow: View {
    let date: Date

    @State private var here = Here.shared

    var body: some View {
        let zone = here.timeZone.zoneLabel(at: date)

        HStack(spacing: RowLayout.columnSpacing) {
            Image(systemName: "location.fill")
                .foregroundStyle(.blue)
                .frame(width: RowLayout.leadingWidth)
            VStack(alignment: .leading, spacing: 1) {
                Text(here.country ?? here.timeZone.identifier)
                    .lineLimit(1)
                Text("\(Text("You're here").foregroundStyle(.blue)) \(Text("· \(zone)").foregroundStyle(.tertiary))")
                    .font(.caption)
                    .lineLimit(1)
            }
            Spacer()
            Text(date.formatted(here.style(.dateTime.hour().minute())))
                .font(.title3)
                .monospacedDigit()
        }
        .padding(.vertical, 2)
    }
}
