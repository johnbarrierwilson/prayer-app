import SwiftUI

struct SyncStatusView: View {
    @Environment(CloudKitSyncMonitor.self) private var syncMonitor
    
    var body: some View {
        if syncMonitor.isSyncing {
            HStack(spacing: 8) {
                ProgressView()
                    .scaleEffect(0.8)
                
                Text("Syncing with iCloud...")
                    .font(.caption)
                    .foregroundStyle(.secondary)
            }
            .padding(.vertical, 8)
            .padding(.horizontal, 16)
            .background(Color(.secondarySystemBackground))
            .clipShape(Capsule())
            .transition(.opacity.combined(with: .move(edge: .bottom)))
            .animation(.easeInOut(duration: 0.3), value: syncMonitor.isSyncing)
        }
    }
}

#Preview {
    VStack {
        Spacer()
        SyncStatusView()
            .environment(CloudKitSyncMonitor())
    }
    .padding()
}