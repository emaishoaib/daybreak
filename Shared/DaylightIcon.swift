import SwiftUI
import WorldTimeKit

struct DaylightIcon: View {
    let daylight: Daylight

    var body: some View {
        Image(systemName: symbol)
            .foregroundStyle(colour)
            .frame(width: RowLayout.subtitleIconWidth)
    }

    private var symbol: String {
        switch daylight {
        case .day: "sun.max.fill"
        case .twilight: "sun.horizon.fill"
        case .night: "moon.fill"
        }
    }

    private var colour: Color {
        switch daylight {
        case .day: .yellow
        case .twilight: .orange
        case .night: .secondary
        }
    }
}
