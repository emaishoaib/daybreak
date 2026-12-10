import SwiftUI

struct GoToTodayButton: View {
    private static let motion = Animation.bouncy(duration: 0.4)

    let moment: ChosenMoment

    @State private var layout = PopUpLayout.shared

    var body: some View {
        TimelineView(.everyMinute) { context in
            if layout.isMonthOpen && !isShowingTodaysMonth(at: context.date) {
                Button {
                    withAnimation(PopUpContent.resizeAnimation) {
                        layout.shownMonth = context.date
                    }
                } label: {
                    HStack(spacing: 5) {
                        Image(systemName: "arrow.uturn.backward")
                            .font(.caption.weight(.semibold))
                        Text("Go to today")
                    }
                    .font(.subheadline)
                    .padding(.horizontal, 10)
                    .padding(.vertical, 3)
                    .background(.blue.opacity(0.25), in: Capsule())
                    .contentShape(Capsule())
                }
                .buttonStyle(.plain)
                .transition(.blurReplace.combined(with: .scale(0.6, anchor: .leading)).animation(Self.motion))
            }
        }
    }

    private func isShowingTodaysMonth(at now: Date) -> Bool {
        let shownMonth = layout.shownMonth ?? moment.date(at: now)
        return Here.shared.calendar.isDate(shownMonth, equalTo: now, toGranularity: .month)
    }
}
