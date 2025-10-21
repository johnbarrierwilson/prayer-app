import SwiftUI
import SwiftData

@main
struct PrayerAppApp: App {
    @State private var syncMonitor = CloudKitSyncMonitor()
    
    var body: some Scene {
        WindowGroup {
            PrayerListView()
                .environment(syncMonitor)
        }
        .modelContainer(Self.sharedModelContainer)
    }

    // MARK: - CloudKit Model Container
    static var sharedModelContainer: ModelContainer = {
        let schema = Schema([
            Prayer.self,
        ])
        let modelConfiguration = ModelConfiguration(schema: schema, isStoredInMemoryOnly: false, cloudKitDatabase: .automatic)

        do {
            return try ModelContainer(for: schema, configurations: [modelConfiguration])
        } catch {
            fatalError("Could not create ModelContainer: \(error)")
        }
    }()
}
