import SwiftUI

struct BalanceRing: View {
    let balanceHours: Double
    let weekDeltaHours: Double

    private var isPositive: Bool { balanceHours >= 0 }

    /// Rein visuelle Skalierung: bei ±20h ist der Ring voll.
    private var progress: Double {
        min(abs(balanceHours) / 20.0, 1.0)
    }

    var body: some View {
        VStack(spacing: 8) {
            ZStack {
                Circle()
                    .stroke(Color(.tertiarySystemFill), lineWidth: 12)
                Circle()
                    .trim(from: 0, to: progress)
                    .stroke(
                        isPositive ? Color("Credit") : Color("Debit"),
                        style: StrokeStyle(lineWidth: 12, lineCap: .round)
                    )
                    .rotationEffect(.degrees(-90))
                    .animation(.easeInOut(duration: 0.4), value: balanceHours)

                VStack(spacing: 2) {
                    Text(balanceHours.hoursLabel)
                        .font(.system(.title3, design: .monospaced))
                        .fontWeight(.bold)
                        .foregroundStyle(isPositive ? Color("Credit") : Color("Debit"))
                    Text("Saldo gesamt")
                        .font(.caption2)
                        .foregroundStyle(.secondary)
                }
            }
            .frame(width: 128, height: 128)

            Text("Diese Woche: \(weekDeltaHours.hoursLabel)")
                .font(.footnote)
                .foregroundStyle(.secondary)
        }
    }
}
