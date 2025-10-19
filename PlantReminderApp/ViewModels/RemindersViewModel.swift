import Foundation
import Combine

final class RemindersViewModel: ObservableObject {
    @Published private(set) var reminders: [PlantReminder] = []
    
    // A simple persistence hook (can be replaced by real storage)
    private let storageKey = "plant_reminders_store"
    private var cancellables: Set<AnyCancellable> = []
    
    init() {
        load()
        
        // Auto-save on change
        $reminders
            .sink { [weak self] items in
                self?.save(items)
            }
            .store(in: &cancellables)
    }
    
    // MARK: - Intents
    
    func add(_ reminder: PlantReminder) {
        reminders.append(reminder)
    }
    
    func toggleCompletedToday(for reminderId: PlantReminder.ID) {
        guard let idx = reminders.firstIndex(where: { $0.id == reminderId }) else { return }
        if reminders[idx].isWateredToday {
            reminders[idx].lastWateredAt = nil
        } else {
            reminders[idx].lastWateredAt = Date()
        }
    }
    
    var progressToday: Double {
        guard !reminders.isEmpty else { return 0 }
        let done = reminders.filter { $0.isWateredToday }.count
        return Double(done) / Double(reminders.count)
    }
    
    // MARK: - Persistence (UserDefaults for now)
    private func save(_ items: [PlantReminder]) {
        do {
            let encoded = try JSONEncoder().encode(items)
            UserDefaults.standard.set(encoded, forKey: storageKey)
        } catch {
            // In real app, log error
        }
    }
    
    private func load() {
        guard let data = UserDefaults.standard.data(forKey: storageKey) else { return }
        do {
            reminders = try JSONDecoder().decode([PlantReminder].self, from: data)
        } catch {
            reminders = []
        }
    }
}
