import SwiftUI

struct DayChip: View {
    private static let widestSamples = (21...27).map { day in
        Date(timeIntervalSince1970: Double(day * 86_400)).formatted(.dateTime.weekday(.abbreviated).day(), in: .gmt)
    }

    let text: String

    var body: some View {
        ZStack {
            ForEach(Self.widestSamples, id: \.self) { Text($0).hidden() }
            Text(text)
        }
        .font(.caption)
        .monospacedDigit()
        .padding(.horizontal, 6)
        .padding(.vertical, 2)
        .foregroundStyle(.orange)
        .background(.orange.opacity(0.18), in: RoundedRectangle(cornerRadius: 4))
    }
}
