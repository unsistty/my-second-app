import AVFoundation
import SwiftUI

struct BackgroundVideoPlayer: UIViewRepresentable {
    var videoName: String
    var videoExtension: String

    func makeUIView(context: Context) -> UIView {
        let view = UIView()  // 기본 뷰 생성

        guard
            let url = Bundle.main.url(
                forResource: videoName,
                withExtension: videoExtension
            )
        else {
            print("비디오 파일을 찾을 수 없습니다.")
            return view
        }  // 비디오 못 찾으면 바로 종료

        let player = AVPlayer(url: url)  // 비디오 플레이어 준비
        let playerLayer = AVPlayerLayer(player: player)  // 레이어 준비

        playerLayer.videoGravity = .resizeAspectFill  // 비율 유지해서 화면 채우기
        view.layer.addSublayer(playerLayer)  // 레이어 위에 영상을 추가함

        DispatchQueue.main.async {
            playerLayer.frame = view.bounds
        }  // 스크린 크기 맞추기

        player.actionAtItemEnd = .none  // 영상이 끝에 다다랐을 때, 멈춤 하지말기
        NotificationCenter.default.addObserver(
            forName: .AVPlayerItemDidPlayToEndTime,
            object: player.currentItem,
            queue: .main
        ) { _ in
            // 영상이 끝나면 다시 초기화해서 재생
            player.seek(to: .zero)
            player.play()
        }

        player.isMuted = true  // (선택) 배경 영상이므로 소리 끄기
        player.play()  // 플레이

        return view
    }

    // 화면을 돌리거나 크기가 바꾸면 화면을 업데이트 함
    func updateUIView(_ uiView: UIView, context: Context) {
        if let playerLayer = uiView.layer.sublayers?.first as? AVPlayerLayer {
            playerLayer.frame = uiView.bounds  // 스크린 크기 다시 조정, 바뀐 화면에 맞춰서
        }
    }
}
