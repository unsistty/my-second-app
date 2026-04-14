import SwiftUI

// 1. 이름 통일 (OceanRoute)
// 하이
enum OceanRoute: Hashable {
    case breath
    case end
}

struct ContentView: View {
    @State var path = NavigationPath()
    @State private var iSS: Bool = false
    @State private var fishCount: Int = 0

    var body: some View {
        NavigationStack(path: $path) {
            ZStack {
                // 배경 비디오
                BackgroundVideoPlayer(
                    videoName: "background_video",
                    videoExtension: "mp4"
                )
                .ignoresSafeArea()

                // 물고기 애니메이션
                fishMove(fishCount: $fishCount)

                // 텍스트 (iSS 상태 바인딩)
                BackgroundText()

                // 2. NavigationLink 수정 (누를 수 있는 버튼 형태 제공)
                // 만약 화면 전체나 특정 이미지를 눌러서 넘어가게 하려면,
                // 이 텍스트 대신 해당 뷰를 이 블록 안에 넣으시면 됩니다.
                boat(isSubmarineShown: $iSS)
            }
            .buttonStyle(.plain)  // 링크 클릭 시 파랗게 변하는 현상 방지
            .onChange(
                of: iSS,
                { oldValue, newValue in
                    if newValue {
                        path.append(OceanRoute.breath)
                        iSS = false
                    }
                }
            )
            // 3. 목적지 라우팅 로직 (ZStack에 부착)
            .navigationDestination(for: OceanRoute.self) { route in
                switch route {
                case .breath:
                    SubmarineExplorationView(path: $path, fishCount: $fishCount)
                case .end:
                    EndView(path: $path, fishCount: $fishCount)
                }
            }
        }
    }
}

#Preview {
    ContentView()
}
