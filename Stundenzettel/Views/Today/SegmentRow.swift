import SwiftUI

struct SegmentRow: View {
    let segment: WorkSegment

    var body: some View {
        HStack {
            HStack(spacing: 4) {
                Text(segment.start.timeLabel)
                    .foregroundStyle(Color("Dawn"))
                Text("–")
                    .foregroundStyle(.secondary)
                Text(segment.end.timeLabel)
                    .foregroundStyle(Color("Dusk"))
            }
            .font(.system(.body, design: .monospaced))
            .fontWeight(.semibold)

            Spacer()

            if segment.breakMinutes > 0 {
                Text("\(segment.breakMinutes) min Pause")
                    .font(.caption)
                    .foregroundStyle(.secondary)
            }

            Text(segment.durationHours.plainHoursLabel)
                .font(.system(.footnote, design: .monospaced))
                .foregroundStyle(.secondary)
                .frame(minWidth: 60, alignment: .trailing)
        }
        .padding(.vertical, 4)
    }
}
