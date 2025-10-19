import SwiftUI

struct TodayReminderView: View {
    @EnvironmentObject private var vm: RemindersViewModel
    @State private var presentAdd: Bool = false
    
    var body: some View {
        ZStack(alignment: .bottomTrailing) {
            VStack(spacing: 16) {
                header
                progress
                list
            }
            .padding(.top, 8)
            .padding(.horizontal)
            
            Button(action: { presentAdd = true }) {
                Image(systemName: "plus")
                    .font(.title2.weight(.bold))
                    .foregroundStyle(.black)
                    .frame(width: 56, height: 56)
                    .background(Color.button)
                    .clipShape(Circle())
                    .shadow(color: .black.opacity(0.3), radius: 10, x: 0, y: 8)
            }
            .padding(24)
            .accessibilityLabel("Add Reminder")
        }
        .background(Color.black.ignoresSafeArea())
        .navigationTitle("My Plants 🌱")
        .sheet(isPresented: $presentAdd) {
            NavigationStack { SetReminderView() }
                .environmentObject(vm)
        }
    }
    
    private var header: some View {
        HStack {
            Text("Your plants are waiting for a sip 💦")
                .foregroundStyle(.white.opacity(0.9))
                .font(.subheadline.weight(.semibold))
            Spacer()
        }
    }
    
    private var progress: some View {
        VStack(alignment: .leading, spacing: 8) {
            let completed = vm.reminders.filter { $0.isWateredToday }.count
            Text("\(completed) of your plants feel loved today✨")
                .foregroundStyle(.white.opacity(0.8))
                .font(.footnote)
            ProgressView(value: vm.progressToday)
                .tint(Color.button)
        }
    }
    
    private var list: some View {
        ScrollView {
            LazyVStack(spacing: 14) {
                ForEach(vm.reminders) { reminder in
                    ReminderRow(reminder: reminder,
                                isCompleted: reminder.isWateredToday,
                                toggle: { vm.toggleCompletedToday(for: reminder.id) })
                }
            }
            .padding(.vertical, 6)
        }
    }
}

private struct ReminderRow: View {
    let reminder: PlantReminder
    let isCompleted: Bool
    let toggle: () -> Void
    
    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            HStack(spacing: 10) {
                Button(action: toggle) {
                    Image(systemName: isCompleted ? "checkmark.circle.fill" : "circle")
                        .font(.title3.weight(.semibold))
                        .foregroundStyle(isCompleted ? Color.button : .white.opacity(0.9))
                }
                VStack(alignment: .leading, spacing: 2) {
                    Text(locationTitle)
                        .font(.caption)
                        .foregroundStyle(.white.opacity(0.6))
                    Text(reminder.name)
                        .font(.headline.weight(.semibold))
                        .foregroundStyle(.white)
                }
                Spacer()
            }
            
            HStack(spacing: 8) {
                TagView(text: reminder.light.title, symbol: "sun.max")
                TagView(text: reminder.waterAmount.title, symbol: "drop")
            }
        }
        .padding(14)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(
            RoundedRectangle(cornerRadius: 14, style: .continuous)
                .fill(isCompleted ? Color.white.opacity(0.08) : Color.white.opacity(0.06))
        )
        .overlay(
            RoundedRectangle(cornerRadius: 14, style: .continuous)
                .stroke(Color.white.opacity(0.08), lineWidth: 1)
        )
    }
    
    private var locationTitle: String {
        "in \(reminder.room.title)"
    }
}

private struct TagView: View {
    let text: String
    let symbol: String
    
    var body: some View {
        HStack(spacing: 6) {
            Image(systemName: symbol)
            Text(text)
        }
        .font(.caption.weight(.semibold))
        .foregroundStyle(.white.opacity(0.9))
        .padding(.vertical, 6)
        .padding(.horizontal, 10)
        .background(Color.white.opacity(0.08))
        .clipShape(Capsule())
    }
}
