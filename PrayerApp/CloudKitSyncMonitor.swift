import SwiftUI
import SwiftData
import Combine

@Observable
class CloudKitSyncMonitor {
    private(set) var isSyncing: Bool = false
    private var syncTimer: Timer?
    private var syncStartTime: Date?
    
    init() {
        // Monitor for model context changes that might indicate sync activity
        startMonitoring()
    }
    
    deinit {
        stopMonitoring()
    }
    
    private func startMonitoring() {
        // Listen for save notifications which might indicate sync activity
        NotificationCenter.default.addObserver(
            self,
            selector: #selector(contextDidSave),
            name: .NSManagedObjectContextDidSave,
            object: nil
        )
    }
    
    private func stopMonitoring() {
        NotificationCenter.default.removeObserver(self)
        syncTimer?.invalidate()
    }
    
    @objc private func contextDidSave() {
        // When context saves, assume sync might be happening
        startSyncingIndicator()
    }
    
    func startSyncingIndicator() {
        guard !isSyncing else { return }
        
        isSyncing = true
        syncStartTime = Date()
        
        // Use a timer to show sync indicator for a reasonable duration
        // This provides user feedback even if we can't directly monitor CloudKit sync
        syncTimer?.invalidate()
        syncTimer = Timer.scheduledTimer(withTimeInterval: 3.0, repeats: false) { [weak self] _ in
            self?.stopSyncingIndicator()
        }
    }
    
    private func stopSyncingIndicator() {
        isSyncing = false
        syncTimer?.invalidate()
        syncTimer = nil
        syncStartTime = nil
    }
    
    // Manual method to indicate sync start (can be called when user performs actions)
    func indicateSync() {
        startSyncingIndicator()
    }
}
