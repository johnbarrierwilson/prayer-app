//
//  SamplePrayersView.swift
//  PrayerApp
//
//  Browse and copy sample prayers to personal prayer list
//

import SwiftUI
import SwiftData

struct SamplePrayersView: View {
    @Environment(\.modelContext) private var modelContext
    @Environment(\.dismiss) private var dismiss
    @State private var searchText = ""
    @State private var selectedCategory = "All"
    @State private var selectedSource = "All Sources"

    let categories = ["All", "General", "Family", "Health", "Work", "Ministry", "Finances", "Relationships", "Guidance", "Thanksgiving"]

    var filteredPrayers: [SamplePrayer] {
        var prayers = SamplePrayers.all

        // Filter by category
        if selectedCategory != "All" {
            prayers = prayers.filter { $0.category == selectedCategory }
        }

        // Filter by source
        if selectedSource != "All Sources" {
            prayers = prayers.filter { $0.source == selectedSource }
        }

        // Filter by search text
        if !searchText.isEmpty {
            prayers = prayers.filter { prayer in
                prayer.title.localizedCaseInsensitiveContains(searchText) ||
                prayer.details.localizedCaseInsensitiveContains(searchText)
            }
        }

        return prayers
    }

    var body: some View {
        NavigationStack {
            VStack(spacing: 0) {
                // Filters
                VStack(spacing: 12) {
                    // Category Filter
                    ScrollView(.horizontal, showsIndicators: false) {
                        HStack(spacing: 8) {
                            ForEach(categories, id: \.self) { category in
                                FilterChip(
                                    title: category,
                                    isSelected: selectedCategory == category
                                ) {
                                    selectedCategory = category
                                }
                            }
                        }
                        .padding(.horizontal)
                    }

                    // Source Filter
                    Picker("Source", selection: $selectedSource) {
                        Text("All Sources").tag("All Sources")
                        ForEach(SamplePrayers.allSources, id: \.self) { source in
                            Text(source).tag(source)
                        }
                    }
                    .pickerStyle(.menu)
                    .padding(.horizontal)
                }
                .padding(.vertical, 8)
                .background(Color(.systemBackground))

                Divider()

                // Prayer List
                if filteredPrayers.isEmpty {
                    ContentUnavailableView(
                        "No Prayers Found",
                        systemImage: "magnifyingglass",
                        description: Text("Try adjusting your filters or search")
                    )
                } else {
                    List {
                        ForEach(filteredPrayers) { prayer in
                            NavigationLink(destination: SamplePrayerDetailView(samplePrayer: prayer)) {
                                SamplePrayerRowView(prayer: prayer)
                            }
                        }
                    }
                    .listStyle(.plain)
                }
            }
            .navigationTitle("Sample Prayers")
            .navigationBarTitleDisplayMode(.large)
            .searchable(text: $searchText, prompt: "Search prayers")
        }
    }
}

// MARK: - Sample Prayer Row
struct SamplePrayerRowView: View {
    let prayer: SamplePrayer

    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            // Title
            Text(prayer.title)
                .font(.headline)
                .foregroundStyle(.primary)

            // Preview of details
            Text(prayer.details)
                .font(.subheadline)
                .foregroundStyle(.secondary)
                .lineLimit(2)

            // Category and Source
            HStack {
                Label(prayer.category, systemImage: "tag")
                    .font(.caption)
                    .foregroundStyle(.white)
                    .padding(.horizontal, 8)
                    .padding(.vertical, 4)
                    .background(categoryColor(for: prayer.category))
                    .clipShape(Capsule())

                Text(prayer.source)
                    .font(.caption)
                    .foregroundStyle(.secondary)
            }
        }
        .padding(.vertical, 4)
    }

    private func categoryColor(for category: String) -> Color {
        switch category {
        case "General": return .blue
        case "Family": return .green
        case "Health": return .red
        case "Work": return .orange
        case "Ministry": return .purple
        case "Finances": return .yellow
        case "Relationships": return .pink
        case "Guidance": return .indigo
        case "Thanksgiving": return .mint
        default: return .gray
        }
    }
}

// MARK: - Filter Chip
struct FilterChip: View {
    let title: String
    let isSelected: Bool
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            Text(title)
                .font(.subheadline)
                .fontWeight(isSelected ? .semibold : .regular)
                .foregroundStyle(isSelected ? .white : .primary)
                .padding(.horizontal, 12)
                .padding(.vertical, 6)
                .background(isSelected ? Color.accentColor : Color(.systemGray5))
                .clipShape(Capsule())
        }
        .buttonStyle(.plain)
    }
}

#Preview {
    SamplePrayersView()
        .modelContainer(for: Prayer.self)
}
