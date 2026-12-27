import SwiftUI
import WorldTimeKit

struct HereTile: View {
    let date: Date

    @State private var here = Here.shared

    var body: some View {
        VStack(alignment: .leading, spacing: 1) {
            HStack(spacing: RowLayout.subtitleSpacing) {
                Image(systemName: "location.fill")
                    .foregroundStyle(.blue)
                    .frame(width: RowLayout.leadingWidth, height: RowLayout.leadingWidth)
                Text(here.country ?? here.timeZone.identifier)
                    .lineLimit(1)
            }
            HStack(spacing: RowLayout.subtitleSpacing) {
                Text("You're here")
                    .font(.caption)
                    .foregroundStyle(.blue)
                    .padding(.leading, RowLayout.leadingWidth + RowLayout.subtitleSpacing)
                    .frame(maxWidth: .infinity, alignment: .leading)
                RowTime(text: here.place.timeText(at: date))
            }
            .lineLimit(1)
        }
    }
}
