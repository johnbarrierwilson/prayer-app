import SwiftUI
import SwiftData

struct AddPrayerView: View {
    @Environment(\.modelContext) private var modelContext
    @Environment(\.dismiss) private var dismiss
    @Environment(CloudKitSyncMonitor.self) private var syncMonitor

    @State private var title: String = ""
    @State private var details: String = ""
    @State private var category: String = "General"
    @State private var prayerType: PrayerType = .oneTime
    @State private var recurrenceFrequency: RecurrenceFrequency = .daily

    let categories = ["General", "Family", "Health", "Work", "Ministry", "Finances", "Relationships", "Guidance", "Thanksgiving"]

    var body: some View {
        NavigationStack {
            Form {
                Section(header: Text("Prayer Request")) {
                    TextField("Title", text: $title)
                        .textInputAutocapitalization(.sentences)

                    TextField("Details (optional)", text: $details, axis: .vertical)
                        .textInputAutocapitalization(.sentences)
                        .lineLimit(5...10)
                }

                Section(header: Text("Category")) {
                    Picker("Category", selection: $category) {
                        ForEach(categories, id: \.self) { category in
                            Text(category).tag(category)
                        }
                    }
                    .pickerStyle(.menu)
                }

                Section(header: Text("Prayer Type")) {
                    Picker("Type", selection: $prayerType) {
                        Text("One-time").tag(PrayerType.oneTime)
                        Text("Recurring").tag(PrayerType.recurring)
                    }
                    .pickerStyle(.segmented)

                    if prayerType == .recurring {
                        Picker("Frequency", selection: $recurrenceFrequency) {
                            Text("Daily").tag(RecurrenceFrequency.daily)
                            Text("Weekly").tag(RecurrenceFrequency.weekly)
                            Text("Monthly").tag(RecurrenceFrequency.monthly)
                        }
                        .pickerStyle(.menu)
                    }
                }
            }
            .navigationTitle("New Prayer")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Cancel") {
                        dismiss()
                    }
                }
                ToolbarItem(placement: .confirmationAction) {
                    Button("Save") {
                        savePrayer()
                    }
                    .disabled(title.trimmingCharacters(in: .whitespaces).isEmpty)
                }
            }
        }
    }

    private func savePrayer() {
        let newPrayer = Prayer(
            title: title.trimmingCharacters(in: .whitespaces),
            details: details.trimmingCharacters(in: .whitespaces),
            category: category,
            prayerType: prayerType,
            recurrenceFrequency: prayerType == .recurring ? recurrenceFrequency : nil
        )
        modelContext.insert(newPrayer)
        
        do {
            try modelContext.save()
            syncMonitor.indicateSync()
        } catch {
            print("Error saving prayer: \(error)")
        }
        
        dismiss()
    }
}

#Preview {
    AddPrayerView()
        .modelContainer(for: Prayer.self, inMemory: true)
}
