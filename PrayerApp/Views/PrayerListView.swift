import SwiftUI
import SwiftData

struct PrayerListView: View {
    @Environment(\.modelContext) private var modelContext
    @Environment(CloudKitSyncMonitor.self) private var syncMonitor
    @Query(sort: \Prayer.dateCreated, order: .reverse) private var prayers: [Prayer]
    @State private var showingAddPrayer = false
    @State private var showingSamplePrayers = false
    @State private var filterOption: FilterOption = .all

    enum FilterOption {
        case all, oneTime, recurring
    }

    var filteredPrayers: [Prayer] {
        switch filterOption {
        case .all:
            return prayers
        case .oneTime:
            return prayers.filter { $0.prayerType == .oneTime }
        case .recurring:
            return prayers.filter { $0.prayerType == .recurring }
        }
    }

    var body: some View {
        NavigationStack {
            ZStack {
                // Main content
                VStack {
                    if prayers.isEmpty {
                        emptyStateView
                    } else {
                        prayerList
                    }
                }
                
                // Sync status indicator overlay at the bottom
                VStack {
                    Spacer()
                    SyncStatusView()
                        .padding(.bottom, 8)
                }
            }
            .navigationTitle("My Prayers")
            .toolbar {
                ToolbarItem(placement: .topBarLeading) {
                    Button(action: { showingSamplePrayers = true }) {
                        Label("Sample Prayers", systemImage: "book.closed")
                    }
                }

                ToolbarItem(placement: .topBarTrailing) {
                    Button(action: { showingAddPrayer = true }) {
                        Image(systemName: "plus")
                    }
                }
            }
            .sheet(isPresented: $showingAddPrayer) {
                AddPrayerView()
            }
            .sheet(isPresented: $showingSamplePrayers) {
                SamplePrayersView()
            }
        }
    }

    private var emptyStateView: some View {
        VStack(spacing: 20) {
            Image(systemName: "hands.sparkles")
                .font(.system(size: 60))
                .foregroundStyle(.secondary)

            Text("No Prayers Yet")
                .font(.title2)
                .fontWeight(.semibold)

            Text("Tap the + button to add your first prayer request")
                .font(.body)
                .foregroundStyle(.secondary)
                .multilineTextAlignment(.center)
                .padding(.horizontal, 40)

            Button {
                showingSamplePrayers = true
            } label: {
                Label("Browse Sample Prayers", systemImage: "book.closed")
                    .font(.subheadline)
                    .padding(.horizontal, 16)
                    .padding(.vertical, 10)
                    .background(Color.accentColor)
                    .foregroundStyle(.white)
                    .clipShape(Capsule())
            }
            .padding(.top, 10)
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
    }

    private var prayerList: some View {
        VStack(spacing: 0) {
            // Filter Picker
            Picker("Filter", selection: $filterOption) {
                Text("All").tag(FilterOption.all)
                Text("One-time").tag(FilterOption.oneTime)
                Text("Recurring").tag(FilterOption.recurring)
            }
            .pickerStyle(.segmented)
            .padding()

            // Prayer List
            List {
                ForEach(filteredPrayers) { prayer in
                    NavigationLink(destination: PrayerDetailView(prayer: prayer)) {
                        PrayerRowView(prayer: prayer)
                    }
                }
                .onDelete(perform: deletePrayers)
            }
            .listStyle(.plain)
        }
    }

    private func deletePrayers(at offsets: IndexSet) {
        for index in offsets {
            let prayer = filteredPrayers[index]
            modelContext.delete(prayer)
        }
        
        // Save context and trigger sync indicator
        do {
            try modelContext.save()
            syncMonitor.indicateSync()
        } catch {
            print("Error saving context: \(error)")
        }
    }
}

struct PrayerRowView: View {
    let prayer: Prayer
    @Environment(\.modelContext) private var modelContext
    @Environment(CloudKitSyncMonitor.self) private var syncMonitor

    var body: some View {
        HStack(alignment: .top, spacing: 12) {
            // Status icon/button
            if prayer.prayerType == .recurring {
                // Recurring prayer - show repeat icon (non-interactive)
                Image(systemName: "repeat.circle.fill")
                    .font(.title2)
                    .foregroundStyle(.purple)
            } else {
                // One-time prayer - show checkmark button
                Button(action: toggleAnswered) {
                    Image(systemName: prayer.isAnswered ? "checkmark.circle.fill" : "circle")
                        .font(.title2)
                        .foregroundStyle(prayer.isAnswered ? .green : .gray)
                }
                .buttonStyle(.plain)
            }

            VStack(alignment: .leading, spacing: 4) {
                Text(prayer.title)
                    .font(.headline)
                    .strikethrough(prayer.prayerType == .oneTime && prayer.isAnswered)
                    .foregroundStyle(prayer.prayerType == .oneTime && prayer.isAnswered ? .secondary : .primary)

                if !prayer.details.isEmpty {
                    Text(prayer.details)
                        .font(.subheadline)
                        .foregroundStyle(.secondary)
                        .lineLimit(2)
                }

                HStack {
                    Text(prayer.category)
                        .font(.caption)
                        .padding(.horizontal, 8)
                        .padding(.vertical, 4)
                        .background(.blue.opacity(0.1))
                        .foregroundStyle(.blue)
                        .clipShape(Capsule())

                    if prayer.prayerType == .recurring, let frequency = prayer.recurrenceFrequency {
                        Text(frequency.rawValue.capitalized)
                            .font(.caption)
                            .padding(.horizontal, 8)
                            .padding(.vertical, 4)
                            .background(.purple.opacity(0.1))
                            .foregroundStyle(.purple)
                            .clipShape(Capsule())
                    }

                    Spacer()

                    Text(prayer.dateCreated, style: .date)
                        .font(.caption)
                        .foregroundStyle(.secondary)
                }
                .padding(.top, 4)
            }
        }
        .padding(.vertical, 4)
    }

    private func toggleAnswered() {
        prayer.isAnswered.toggle()
        prayer.dateAnswered = prayer.isAnswered ? Date() : nil
        
        do {
            try modelContext.save()
            syncMonitor.indicateSync()
        } catch {
            print("Error saving context: \(error)")
        }
    }
}

#Preview {
    PrayerListView()
        .modelContainer(for: Prayer.self, inMemory: true)
}
