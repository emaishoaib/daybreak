import SwiftUI
import WorldTimeKit

struct MonthCard: View {
    private static let goToTodayMotion = Animation.bouncy(duration: 0.4)

    let moment: ChosenMoment

    @State private var layout = PopUpLayout.shared

    var body: some View {
        TimelineView(.everyMinute) { context in
            let date = moment.date(at: context.date)
            let calendar = Here.shared.calendar
            let grid = MonthGrid(containing: layout.shownMonth ?? date, calendar: calendar)
            let isShowingTodaysMonth = calendar.isDate(grid.start, equalTo: context.date, toGranularity: .month)

            VStack(spacing: 8) {
                HStack {
                    MonthArrow(symbol: "chevron.left", label: "Previous month") {
                        show(calendar.date(byAdding: .month, value: -1, to: grid.start))
                    }
                    Spacer()
                    Text(grid.start.formatted(Here.shared.style(.dateTime.month(.wide).year())))
                        .font(.subheadline.weight(.semibold))
                    Spacer()
                    MonthArrow(symbol: "chevron.right", label: "Next month") {
                        show(calendar.date(byAdding: .month, value: 1, to: grid.start))
                    }
                }
                if !isShowingTodaysMonth {
                    GoToTodayButton {
                        show(context.date)
                    }
                    .transition(.blurReplace.combined(with: .scale(0.6, anchor: .top)).animation(Self.goToTodayMotion))
                }
                MonthView(grid: grid, selected: date, today: context.date) { day in
                    moment.choose(day: day, at: context.date)
                    show(nil)
                }
            }
            .padding(10)
            .background(.white.opacity(0.05), in: RoundedRectangle(cornerRadius: 10))
        }
        .onChange(of: moment.state) {
            layout.shownMonth = nil
        }
    }

    private func show(_ month: Date?) {
        withAnimation(PopUpContent.resizeAnimation) {
            layout.shownMonth = month
        }
    }
}

private struct GoToTodayButton: View {
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            HStack(spacing: 5) {
                Image(systemName: "arrow.uturn.backward")
                    .font(.caption.weight(.semibold))
                Text("Go to today")
            }
            .font(.caption)
            .padding(.horizontal, 10)
            .padding(.vertical, 3)
            .background(.blue.opacity(0.25), in: Capsule())
            .contentShape(Capsule())
        }
        .buttonStyle(.plain)
    }
}

private struct MonthArrow: View {
    let symbol: String
    let label: String
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            Image(systemName: symbol)
                .frame(width: 24, height: 20)
                .contentShape(Rectangle())
        }
        .buttonStyle(.borderless)
        .accessibilityLabel(label)
    }
}
