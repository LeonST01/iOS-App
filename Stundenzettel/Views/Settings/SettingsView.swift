import SwiftUI
import SwiftData

struct SettingsView: View {
    @Environment(\.modelContext) private var modelContext
    @Query private var settingsList: [AppSettings]

    var body: some View {
        NavigationStack {
            Group {
                if let settings = settingsList.first {
                    SettingsForm(settings: settings)
                } else {
                    ProgressView()
                        .onAppear { modelContext.insert(AppSettings()) }
                }
            }
            .navigationTitle("Einstellungen")
        }
    }
}

private struct SettingsForm: View {
    @Bindable var settings: AppSettings

    var body: some View {
        Form {
            Section("Wochenstunden") {
                Stepper(value: $settings.weeklyTargetHours, in: 1...60, step: 0.5) {
                    Text("\(settings.weeklyTargetHours, specifier: "%.1f") Stunden")
                        .font(.system(.body, design: .monospaced))
                }
            }

            Section("Arbeitstage") {
                HStack {
                    Spacer(minLength: 0)
                    ForEach(Weekday.mondayToSunday) { day in
                        WeekdayToggle(day: day, settings: settings)
                    }
                    Spacer(minLength: 0)
                }
            }

            Section {
                DatePicker("Saldo läuft seit", selection: $settings.balanceStartDate, displayedComponents: .date)
            } footer: {
                Text("Ab diesem Datum werden Über- und Minusstunden über die Wochen hinweg aufsummiert.")
            }
        }
    }
}

private struct WeekdayToggle: View {
    let day: Weekday
    @Bindable var settings: AppSettings

    private var isActive: Bool { settings.workdays.contains(day) }

    var body: some View {
        Button {
            var updated = settings.workdays
            if isActive { updated.remove(day) } else { updated.insert(day) }
            settings.workdays = updated
        } label: {
            Text(day.shortLabel)
                .font(.caption.weight(.bold))
                .frame(width: 30, height: 30)
                .background(isActive ? Color("Dusk") : Color(.tertiarySystemFill))
                .foregroundStyle(isActive ? .white : .secondary)
                .clipShape(Circle())
        }
        .buttonStyle(.plain)
    }
}
