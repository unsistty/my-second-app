import SwiftUI

struct EndView: View {

    @Binding var path: NavigationPath
    @Binding var fishCount: Int

    var body: some View {
        ZStack {
            BackgroundVideoPlayer(
                videoName: "background_video",
                videoExtension: "mp4"
            )
            .ignoresSafeArea()

            fishMove(fishCount: $fishCount)
            BreathReport(fishCount: $fishCount)
            retryButton(path: $path).position(x: 200, y: 670)
        }
    }
}

#Preview {
    // path와 fishCount 두 자리에 각각 .constant()를 넣어줍니다.
    EndView(path: .constant(NavigationPath()), fishCount: .constant(1))
}
