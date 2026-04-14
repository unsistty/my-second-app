import AVFoundation
import Combine
import SwiftUI

class MicMonitor: ObservableObject {
    private var audioRecorder: AVAudioRecorder?  // 소리 듣기
    private var timer: Timer?
    private var audioPlayer: AVAudioPlayer?  // 스피커

    @Published var fillLevel: CGFloat = 0.0  // 물 차오르는 게이지
    @Published var isWavePlaying = false  // 재생 중인지 확인하는 스위치

    init() { setupAudioPlayer() }

    func startMonitoring() {
        let audioSession = AVAudioSession.sharedInstance()
        do {
            try audioSession.setCategory(
                .playAndRecord,
                mode: .default,
                options: [.defaultToSpeaker]
            )
            try audioSession.setActive(true)

            let url = URL(fileURLWithPath: "/dev/null")
            let settings: [String: Any] = [
                AVFormatIDKey: Int(kAudioFormatAppleLossless),
                AVSampleRateKey: 44100.0,
                AVNumberOfChannelsKey: 1,
                AVEncoderAudioQualityKey: AVAudioQuality.max.rawValue,
            ]

            audioRecorder = try AVAudioRecorder(url: url, settings: settings)
            audioRecorder?.isMeteringEnabled = true
            audioRecorder?.record()

            timer = Timer.scheduledTimer(
                timeInterval: 0.05,
                target: self,
                selector: #selector(checkMicLevel),
                userInfo: nil,
                repeats: true
            )
        } catch {
            print("마이크 설정 실패")
        }
    }

    @objc private func checkMicLevel() {
        guard let recorder = audioRecorder else { return }
        recorder.updateMeters()

        // 💡 1. 이미 파도 소리가 재생 중(이벤트 발생 중)이라면, 아래 로직을 무시하고 종료합니다.
        if isWavePlaying { return }

        let power = recorder.averagePower(forChannel: 0)

        // print(power)

        if power > -52 {
            DispatchQueue.main.async {
                withAnimation(.linear(duration: 0.1)) {
                    self.fillLevel = min(self.fillLevel + 0.0083, 1.0)
                }

                // 💡 2. 매번 소리를 내는 게 아니라, 게이지가 1.0(100%)이 되었을 때 딱 한 번만 실행합니다!
                if self.fillLevel >= 1.0 {
                    self.playWaveSound()
                }
            }

        }
    }

    private func setupAudioPlayer() {
        if let soundURL = Bundle.main.url(
            forResource: "wave_sound",
            withExtension: "mp3"
        ) {
            do {
                audioPlayer = try AVAudioPlayer(contentsOf: soundURL)
                audioPlayer?.prepareToPlay()
            } catch {
                print("오디오 파일 로드 실패")
            }
        }
    }

    private func playWaveSound() {
        isWavePlaying = true  // 마이크 입력 무시용 : 파도 소리 재생

        audioPlayer?.volume = 0.0  // 스피커 볼륨 0으로 재생
        audioPlayer?.play()

        audioPlayer?.setVolume(1.0, fadeDuration: 3.0)
        /* DispatchQueue.main.asyncAfter(deadline: .now() + 5.0) {
            self.isWavePlaying = false
            withAnimation(.easeInOut(duration: 2.0)) {
                self.fillLevel = 0.0
            }
        }*/
    }

    func stopMonitoring() {
        timer?.invalidate()
        audioRecorder?.stop()
    }
}
