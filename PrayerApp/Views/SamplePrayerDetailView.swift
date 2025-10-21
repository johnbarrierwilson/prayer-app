//
//  SamplePrayerDetailView.swift
//  PrayerApp
//
//  Detailed view of a sample prayer with ability to copy to personal prayer list
//

import SwiftUI
import SwiftData

struct SamplePrayerDetailView: View {
    @Environment(\.modelContext) private var modelContext
    @Environment(\.dismiss) private var dismiss
    let samplePrayer: SamplePrayer

    @State private var showingCopyConfirmation = false
    @State private var showingCopySheet = false
    @State private var copiedTitle = ""
    @State private var copiedDetails = ""
    @State private var copiedCategory = ""

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 20) {
                // Source Card
                HStack {
                    Image(systemName: "book.closed")
                        .foregroundStyle(.secondary)
                    Text(samplePrayer.source)
                        .font(.subheadline)
                        .foregroundStyle(.secondary)
                    Spacer()
                }
                .padding()
                .background(Color(.systemGray6))
                .clipShape(RoundedRectangle(cornerRadius: 10))

                // Title
                Text(samplePrayer.title)
                    .font(.title2)
                    .fontWeight(.bold)

                // Category Badge
                Label(samplePrayer.category, systemImage: "tag")
                    .font(.subheadline)
                    .foregroundStyle(.white)
                    .padding(.horizontal, 12)
                    .padding(.vertical, 6)
                    .background(categoryColor(for: samplePrayer.category))
                    .clipShape(Capsule())

                Divider()

                // Prayer Text
                Text(samplePrayer.details)
                    .font(.body)
                    .lineSpacing(6)
                    .textSelection(.enabled)

                Spacer(minLength: 20)
            }
            .padding()
        }
        .navigationBarTitleDisplayMode(.inline)
        .toolbar {
            ToolbarItem(placement: .primaryAction) {
                Button {
                    showCopySheet()
                } label: {
                    Label("Add to My Prayers", systemImage: "plus.circle.fill")
                }
            }
        }
        .sheet(isPresented: $showingCopySheet) {
            NavigationStack {
                CopyPrayerSheet(
                    title: $copiedTitle,
                    details: $copiedDetails,
                    category: $copiedCategory,
                    onSave: copyToMyPrayers
                )
            }
        }
        .alert("Added to Your Prayers", isPresented: $showingCopyConfirmation) {
            Button("OK", role: .cancel) {
                dismiss()
            }
        } message: {
            Text("This prayer has been added to your personal prayer list.")
        }
    }

    private func showCopySheet() {
        copiedTitle = samplePrayer.title
        copiedDetails = samplePrayer.details
        copiedCategory = samplePrayer.category
        showingCopySheet = true
    }

    private func copyToMyPrayers() {
        let newPrayer = Prayer(
            title: copiedTitle.trimmingCharacters(in: .whitespacesAndNewlines),
            details: copiedDetails.trimmingCharacters(in: .whitespacesAndNewlines),
            category: copiedCategory
        )

        modelContext.insert(newPrayer)

        do {
            try modelContext.save()
            showingCopySheet = false
            showingCopyConfirmation = true
        } catch {
            print("Failed to save prayer: \(error)")
        }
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

// MARK: - Copy Prayer Sheet
struct CopyPrayerSheet: View {
    @Environment(\.dismiss) private var dismiss
    @Binding var title: String
    @Binding var details: String
    @Binding var category: String
    let onSave: () -> Void

    let categories = ["General", "Family", "Health", "Work", "Ministry", "Finances", "Relationships", "Guidance", "Thanksgiving"]

    var body: some View {
        Form {
            Section(header: Text("Prayer Title")) {
                TextField("Title", text: $title)
            }

            Section(header: Text("Prayer Details")) {
                TextEditor(text: $details)
                    .frame(minHeight: 150)
            }

            Section(header: Text("Category")) {
                Picker("Category", selection: $category) {
                    ForEach(categories, id: \.self) { category in
                        Text(category).tag(category)
                    }
                }
                .pickerStyle(.menu)
            }

            Section {
                Text("You can edit this prayer before adding it to your list. The original text will remain in the sample prayers.")
                    .font(.caption)
                    .foregroundStyle(.secondary)
            }
        }
        .navigationTitle("Add to My Prayers")
        .navigationBarTitleDisplayMode(.inline)
        .toolbar {
            ToolbarItem(placement: .cancellationAction) {
                Button("Cancel") {
                    dismiss()
                }
            }

            ToolbarItem(placement: .confirmationAction) {
                Button("Add") {
                    onSave()
                }
                .disabled(title.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty)
            }
        }
    }
}

#Preview {
    NavigationStack {
        SamplePrayerDetailView(samplePrayer: SamplePrayers.all[0])
            .modelContainer(for: Prayer.self)
    }
}
