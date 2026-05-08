import SwiftUI

// Row of filled/unfilled 22×4pt bars — used in BookingFlow and HireFlow
struct StepProgressDots: View {
    let total: Int
    let current: Int  // 0-indexed
    @Environment(\.theme) private var theme

    var body: some View {
        HStack(spacing: 4) {
            ForEach(0..<total, id: \.self) { i in
                RoundedRectangle(cornerRadius: 2)
                    .fill(i <= current ? theme.accent : theme.line)
                    .frame(width: 22, height: 4)
                    .animation(.easeInOut(duration: 0.25), value: current)
            }
        }
    }
}
