import SwiftUI

struct AlarmView: View {
  let fakeTime: Date
  let onStop: () -> Void

  @StateObject private var soundPlayer = AlarmSoundPlayer()

  private var timeString: String {
    fakeTime.formatted(date: .omitted, time: .shortened)
  }

  var body: some View {
    ZStack {
      Color.black.ignoresSafeArea()

      VStack(spacing: 0) {
        Spacer()

        Text("Alarm")
          .font(.title3)
          .foregroundStyle(.white.opacity(0.7))

        Text(timeString)
          .font(.system(size: 82, weight: .thin, design: .default))
          .foregroundStyle(.white)
          .minimumScaleFactor(0.5)
          .lineLimit(1)
          .padding(.top, 4)

        Spacer()

        Button(action: stopAlarm) {
          Text("Stop")
            .font(.title3.weight(.semibold))
            .foregroundStyle(.white)
            .frame(maxWidth: .infinity)
            .padding(.vertical, 18)
            .background(Color(red: 1.0, green: 0.27, blue: 0.23))
            .clipShape(Capsule())
        }
        .padding(.horizontal, 24)
        .padding(.bottom, 48)
      }
    }
    .onAppear {
      UIApplication.shared.isIdleTimerDisabled = true
      soundPlayer.play()
    }
    .onDisappear {
      soundPlayer.stop()
    }
  }

  private func stopAlarm() {
    soundPlayer.stop()
    onStop()
  }
}

#Preview {
  AlarmView(
    fakeTime: Calendar.current.date(from: DateComponents(hour: 7, minute: 0)) ?? Date(),
    onStop: {}
  )
}
