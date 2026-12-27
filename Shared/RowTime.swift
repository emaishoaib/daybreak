import SwiftUI

struct RowTime: View {
    private static let widestSamples = [10, 22].map { hour in
        Date(timeIntervalSince1970: Double(hour * 3600 + 58 * 60)).formatted(.dateTime.hour().minute(), in: .gmt)
    }

    let text: String

    var body: some View {
        ZStack(alignment: .trailing) {
            ForEach(Self.widestSamples, id: \.self) { Text($0).hidden() }
            Text(text)
        }
        .font(.title3)
        .monospacedDigit()
    }
}
