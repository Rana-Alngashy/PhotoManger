import SwiftUI

struct StartJournyView: View {
    var body: some View {
        NavigationStack {
            ZStack {
                Color.black.ignoresSafeArea()
                
                VStack(spacing: 16) {
                    Spacer(minLength: 10)
                    Image("logo1")
                        .resizable()
                        .scaledToFit()
                        .frame(width: 200, height: 200)
                        .padding(.bottom, 10)
                    
                    Text("Start your plant journey!")
                        .foregroundColor(.white)
                        .font(.system(size: 24, weight: .semibold))
                        .multilineTextAlignment(.center)
                    
                    Text("Now all your plants will be in one place and we will help you take care of them :)🪴")
                        .font(.system(size: 16))
                        .foregroundColor(.ftext)
                        .multilineTextAlignment(.center)
                        .padding(.horizontal, 40)
                        .padding(.bottom, 20)
                    
                    Spacer()
                    
                    NavigationLink(destination: SetReminderView()) {
                        Text("Set Plant Reminder")
                            .font(.headline)
                            .padding()
                            .frame(maxWidth: .infinity)
                            .background(Color.button)
                            .foregroundColor(.white)
                            .clipShape(Capsule())
                    }
                    .padding(.horizontal, 40)
                    .padding(.bottom, 40)
                }
                .navigationTitle("My Plants 🌱")
                .navigationBarTitleDisplayMode(.large)
            }
        }
    }
}

#Preview {
    StartJournyView()
}
