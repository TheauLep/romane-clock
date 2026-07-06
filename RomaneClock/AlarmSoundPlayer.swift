import AVFoundation
import Combine

final class AlarmSoundPlayer: ObservableObject {
  private var player: AVAudioPlayer?

  func play() {
    stop()

    do {
      let session = AVAudioSession.sharedInstance()
      try session.setCategory(.playback, mode: .default)
      try session.setActive(true)

      guard let url = Bundle.main.url(forResource: "alarm", withExtension: "wav") else {
        return
      }

      let audioPlayer = try AVAudioPlayer(contentsOf: url)
      audioPlayer.numberOfLoops = -1
      audioPlayer.prepareToPlay()
      audioPlayer.play()
      player = audioPlayer
    } catch {
      player = nil
    }
  }

  func stop() {
    player?.stop()
    player = nil

    try? AVAudioSession.sharedInstance().setActive(false, options: .notifyOthersOnDeactivation)
  }
}
