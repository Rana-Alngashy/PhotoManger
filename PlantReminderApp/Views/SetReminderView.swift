import SwiftUI

struct SetReminderView: View {
    @Environment(\.dismiss) private var dismiss
    @EnvironmentObject private var vm: RemindersViewModel
    
    @State private var plantName: String = ""
    @State private var room: RoomLocation = .bedroom
    @State private var light: LightLevel = .fullSun
    @State private var waterAmount: WaterAmount = .ml20to50
    @State private var frequency: WateringFrequency = .everyDay
    @State private var goToToday = false
    
    var body: some View {
        VStack(spacing: 18) {
            // Text field card
            HStack {
                Text("Plant Name")
                    .foregroundStyle(.white.opacity(0.9))
                TextField("Pothos", text: $plantName)
                    .textInputAutocapitalization(.words)
                    .disableAutocorrection(true)
                    .tint(.white)
                    .foregroundStyle(.white)
                    .padding(10)
                    .background(Color.white.opacity(0.06))
                    .clipShape(RoundedRectangle(cornerRadius: 12, style: .continuous))
            }
            .padding(.horizontal)
            .padding(.top, 12)
            
            VStack(spacing: 14) {
                ArrowStepper(
                    title: "Room",
                    options: RoomLocation.allCases,
                    selection: $room,
                    subtitleProvider: { $0.title }
                )
                ArrowStepper(
                    title: "Light",
                    options: LightLevel.allCases,
                    selection: $light,
                    subtitleProvider: { $0.title }
                )
                ArrowStepper(
                    title: "Watering Days",
                    options: WateringFrequency.allCases,
                    selection: $frequency,
                    subtitleProvider: { $0.title }
                )
                ArrowStepper(
                    title: "Water",
                    options: WaterAmount.allCases,
                    selection: $waterAmount,
                    subtitleProvider: { $0.title }
                )
            }
            .padding(.horizontal)
            
            Spacer()
            
            NavigationLink(isActive: $goToToday) {
                TodayReminderView()
            } label: { EmptyView() }
        }
        .background(Color.black.ignoresSafeArea())
        .navigationTitle("Set Reminder")
        .navigationBarTitleDisplayMode(.inline)
        .toolbar {
            ToolbarItem(placement: .topBarLeading) {
                Button {
                    dismiss()
                } label: {
                    Image(systemName: "xmark")
                        .font(.headline)
                        .foregroundStyle(.white)
                        .padding(8)
                        .background(Color.white.opacity(0.08))
                        .clipShape(Circle())
                }
                .accessibilityLabel("Cancel")
            }
            ToolbarItem(placement: .topBarTrailing) {
                Button(action: save) {
                    Image(systemName: "checkmark")
                        .font(.headline)
                        .foregroundStyle(.black)
                        .padding(10)
                        .background(Color.button)
                        .clipShape(Circle())
                }
                .disabled(plantName.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty)
                .accessibilityLabel("Save Reminder")
            }
        }
    }
    
    private func save() {
        let trimmed = plantName.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !trimmed.isEmpty else { return }
        let reminder = PlantReminder(
            name: trimmed,
            room: room,
            light: light,
            waterAmount: waterAmount,
            frequency: frequency
        )
        vm.add(reminder)
        goToToday = true
    }
}
