import SwiftUI

struct ContentView: View {
  @State private var fakeAlarmTime = Calendar.current.date(
    from: DateComponents(hour: 7, minute: 0)
  ) ?? Date()
  @State private var delaySeconds = 10
  @State private var secondsRemaining = 0
  @State private var isCountingDown = false
  @State private var showAlarm = false
  @State private var countdownTask: Task<Void, Never>?

  var body: some View {
    NavigationStack {
      Form {
        Section("Fake alarm time") {
          DatePicker(
            "Time to display",
            selection: $fakeAlarmTime,
            displayedComponents: .hourAndMinute
          )
          .disabled(isCountingDown)
        }

        Section("Delay before alarm") {
          Stepper(
            value: $delaySeconds,
            in: 1...300,
            step: 1
          ) {
            Text("\(delaySeconds) seconds")
          }
          .disabled(isCountingDown)
        }

        Section {
          if isCountingDown {
            HStack {
              Spacer()
              VStack(spacing: 8) {
                Text("Alarm in")
                  .font(.subheadline)
                  .foregroundStyle(.secondary)
                Text("\(secondsRemaining)")
                  .font(.system(size: 48, weight: .bold, design: .rounded))
                  .monospacedDigit()
                  .contentTransition(.numericText())
              }
              Spacer()
            }
            .listRowBackground(Color.clear)
          }

          Button {
            startCountdown()
          } label: {
            HStack {
              Spacer()
              Text(isCountingDown ? "Counting down…" : "Start")
                .fontWeight(.semibold)
              Spacer()
            }
          }
          .disabled(isCountingDown)
        }
      }
      .navigationTitle("Romane Clock")
      .onDisappear {
        stopCountdown()
        setScreenAwake(false)
      }
      .fullScreenCover(isPresented: $showAlarm) {
        AlarmView(fakeTime: fakeAlarmTime) {
          showAlarm = false
          setScreenAwake(false)
        }
      }
    }
  }

  private func startCountdown() {
    stopCountdown()
    secondsRemaining = delaySeconds
    isCountingDown = true
    setScreenAwake(true)

    countdownTask = Task {
      for remaining in stride(from: delaySeconds, through: 1, by: -1) {
        if Task.isCancelled { return }

        await MainActor.run {
          withAnimation {
            secondsRemaining = remaining
          }
        }

        if remaining == 1 { break }
        try? await Task.sleep(for: .seconds(1))
      }

      if Task.isCancelled { return }

      await MainActor.run {
        isCountingDown = false
        UINotificationFeedbackGenerator().notificationOccurred(.success)
        showAlarm = true
      }
    }
  }

  private func stopCountdown() {
    countdownTask?.cancel()
    countdownTask = nil
    isCountingDown = false
  }

  private func setScreenAwake(_ awake: Bool) {
    UIApplication.shared.isIdleTimerDisabled = awake
  }
}

#Preview {
  ContentView()
}
