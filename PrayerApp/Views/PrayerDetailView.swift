import SwiftUI
import SwiftData

struct PrayerDetailView: View {
    @Bindable var prayer: Prayer
    @Environment(\.modelContext) private var modelContext
    @Environment(\.dismiss) private var dismiss
    @Environment(CloudKitSyncMonitor.self) private var syncMonitor
    @State private var isEditing = false

    let categories = ["General", "Family", "Health", "Work", "Ministry", "Finances", "Relationships", "Guidance", "Thanksgiving"]

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 20) {
                // Status Card
                statusCard

                // Title and Details
                if isEditing {
                    editingView
                } else {
                    displayView
                }

                // Dates Section
                datesSection

                Spacer()
            }
            .padding()
        }
        .navigationTitle("Prayer Details")
        .navigationBarTitleDisplayMode(.inline)
        .toolbar {
            ToolbarItem(placement: .primaryAction) {
                Button(isEditing ? "Done" : "Edit") {
                    if isEditing {
                        do {
                            try modelContext.save()
                            syncMonitor.indicateSync()
                        } catch {
                            print("Error saving prayer: \(error)")
                        }
                    }
                    isEditing.toggle()
                }
            }
        }
    }

    private var statusCard: some View {
        VStack(spacing: 12) {
            // Prayer type status
            HStack {
                if prayer.prayerType == .recurring {
                    Image(systemName: "repeat.circle.fill")
                        .font(.title)
                        .foregroundStyle(.purple)

                    VStack(alignment: .leading) {
                        Text("Recurring Prayer")
                            .font(.headline)
                            .foregroundStyle(.purple)

                        if let frequency = prayer.recurrenceFrequency {
                            Text(frequency.rawValue.capitalized)
                                .font(.caption)
                                .foregroundStyle(.secondary)
                        }
                    }
                } else {
                    Image(systemName: prayer.isAnswered ? "checkmark.circle.fill" : "circle")
                        .font(.title)
                        .foregroundStyle(prayer.isAnswered ? .green : .gray)

                    VStack(alignment: .leading) {
                        Text(prayer.isAnswered ? "Answered Prayer" : "Active Prayer")
                            .font(.headline)
                            .foregroundStyle(prayer.isAnswered ? .green : .primary)

                        if let answeredDate = prayer.dateAnswered, prayer.isAnswered {
                            Text("Answered on \(answeredDate.formatted(date: .abbreviated, time: .omitted))")
                                .font(.caption)
                                .foregroundStyle(.secondary)
                        }
                    }
                }

                Spacer()

                if prayer.prayerType == .oneTime {
                    Button(action: toggleAnswered) {
                        Text(prayer.isAnswered ? "Mark Unanswered" : "Mark Answered")
                            .font(.caption)
                            .padding(.horizontal, 12)
                            .padding(.vertical, 6)
                            .background(prayer.isAnswered ? Color.gray.opacity(0.2) : Color.green.opacity(0.2))
                            .foregroundStyle(prayer.isAnswered ? .gray : .green)
                            .clipShape(Capsule())
                    }
                }
            }
        }
        .padding()
        .background(
            RoundedRectangle(cornerRadius: 12)
                .fill(prayer.prayerType == .recurring ? Color.purple.opacity(0.1) : (prayer.isAnswered ? Color.green.opacity(0.1) : Color.gray.opacity(0.1)))
        )
    }

    private var displayView: some View {
        VStack(alignment: .leading, spacing: 16) {
            VStack(alignment: .leading, spacing: 8) {
                Text("Prayer Request")
                    .font(.subheadline)
                    .foregroundStyle(.secondary)

                Text(prayer.title)
                    .font(.title2)
                    .fontWeight(.semibold)
            }

            if !prayer.details.isEmpty {
                VStack(alignment: .leading, spacing: 8) {
                    Text("Details")
                        .font(.subheadline)
                        .foregroundStyle(.secondary)

                    Text(prayer.details)
                        .font(.body)
                }
            }

            VStack(alignment: .leading, spacing: 8) {
                Text("Category")
                    .font(.subheadline)
                    .foregroundStyle(.secondary)

                Text(prayer.category)
                    .padding(.horizontal, 12)
                    .padding(.vertical, 6)
                    .background(.blue.opacity(0.1))
                    .foregroundStyle(.blue)
                    .clipShape(Capsule())
            }

            VStack(alignment: .leading, spacing: 8) {
                Text("Prayer Type")
                    .font(.subheadline)
                    .foregroundStyle(.secondary)

                HStack {
                    Text(prayer.prayerType == .oneTime ? "One-time" : "Recurring")
                        .padding(.horizontal, 12)
                        .padding(.vertical, 6)
                        .background(prayer.prayerType == .recurring ? Color.purple.opacity(0.1) : Color.gray.opacity(0.1))
                        .foregroundStyle(prayer.prayerType == .recurring ? .purple : .gray)
                        .clipShape(Capsule())

                    if prayer.prayerType == .recurring, let frequency = prayer.recurrenceFrequency {
                        Text(frequency.rawValue.capitalized)
                            .padding(.horizontal, 12)
                            .padding(.vertical, 6)
                            .background(.purple.opacity(0.1))
                            .foregroundStyle(.purple)
                            .clipShape(Capsule())
                    }
                }
            }
        }
    }

    private var editingView: some View {
        VStack(alignment: .leading, spacing: 16) {
            VStack(alignment: .leading, spacing: 8) {
                Text("Prayer Request")
                    .font(.subheadline)
                    .foregroundStyle(.secondary)

                TextField("Title", text: $prayer.title)
                    .textFieldStyle(.roundedBorder)
                    .textInputAutocapitalization(.sentences)
            }

            VStack(alignment: .leading, spacing: 8) {
                Text("Details")
                    .font(.subheadline)
                    .foregroundStyle(.secondary)

                TextField("Details", text: $prayer.details, axis: .vertical)
                    .textFieldStyle(.roundedBorder)
                    .textInputAutocapitalization(.sentences)
                    .lineLimit(5...10)
            }

            VStack(alignment: .leading, spacing: 8) {
                Text("Category")
                    .font(.subheadline)
                    .foregroundStyle(.secondary)

                Picker("Category", selection: $prayer.category) {
                    ForEach(categories, id: \.self) { category in
                        Text(category).tag(category)
                    }
                }
                .pickerStyle(.menu)
            }

            VStack(alignment: .leading, spacing: 8) {
                Text("Prayer Type")
                    .font(.subheadline)
                    .foregroundStyle(.secondary)

                Picker("Type", selection: $prayer.prayerType) {
                    Text("One-time").tag(PrayerType.oneTime)
                    Text("Recurring").tag(PrayerType.recurring)
                }
                .pickerStyle(.segmented)
                .onChange(of: prayer.prayerType) { oldValue, newValue in
                    if newValue == .oneTime {
                        prayer.recurrenceFrequency = nil
                    } else if prayer.recurrenceFrequency == nil {
                        prayer.recurrenceFrequency = .daily
                    }
                }

                if prayer.prayerType == .recurring {
                    Picker("Frequency", selection: Binding(
                        get: { prayer.recurrenceFrequency ?? .daily },
                        set: { prayer.recurrenceFrequency = $0 }
                    )) {
                        Text("Daily").tag(RecurrenceFrequency.daily)
                        Text("Weekly").tag(RecurrenceFrequency.weekly)
                        Text("Monthly").tag(RecurrenceFrequency.monthly)
                    }
                    .pickerStyle(.menu)
                }
            }
        }
    }

    private var datesSection: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text("Timeline")
                .font(.headline)

            VStack(spacing: 8) {
                HStack {
                    Image(systemName: "calendar.badge.plus")
                        .foregroundStyle(.blue)
                    Text("Created:")
                    Spacer()
                    Text(prayer.dateCreated.formatted(date: .abbreviated, time: .shortened))
                }
                .font(.subheadline)

                if let answeredDate = prayer.dateAnswered, prayer.isAnswered {
                    Divider()
                    HStack {
                        Image(systemName: "calendar.badge.checkmark")
                            .foregroundStyle(.green)
                        Text("Answered:")
                        Spacer()
                        Text(answeredDate.formatted(date: .abbreviated, time: .shortened))
                    }
                    .font(.subheadline)
                }
            }
            .padding()
            .background(
                RoundedRectangle(cornerRadius: 12)
                    .fill(Color.gray.opacity(0.1))
            )
        }
    }

    private func toggleAnswered() {
        prayer.isAnswered.toggle()
        prayer.dateAnswered = prayer.isAnswered ? Date() : nil
        
        do {
            try modelContext.save()
            syncMonitor.indicateSync()
        } catch {
            print("Error saving prayer: \(error)")
        }
    }
}

#Preview {
    NavigationStack {
        PrayerDetailView(prayer: Prayer(title: "Sample Prayer", details: "Please help guide me in this decision", category: "Guidance"))
    }
    .modelContainer(for: Prayer.self, inMemory: true)
}
