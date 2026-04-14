import Combine
import SwiftUI

struct SubmarineExplorationView: View {
    @StateObject private var micMonitor = MicMonitor()
    // @State private var isActive = false
    @Binding var path: NavigationPath
    @State private var endView: Bool = false
    @State private var textOpacity: Double = 1.0  // 텍스트 불투명도 조절
    @Binding var fishCount: Int

    var body: some View {
        ZStack {
            // 어두운 배경색
            Color(red: 0.1, green: 0.1, blue: 0.15)
                .ignoresSafeArea()

            TimelineView(.animation) { context in
                // 1. 시간에 따른 파도 속도 계산
                let time = context.date.timeIntervalSinceReferenceDate * 2.0

                // 2. 마이크 게이지(0.0 ~ 1.0)를 Y축 기본 높이로 변환Ç
                // (0.95는 바닥 쪽, 0.05는 천장 쪽입니다)
                let fill = Float(micMonitor.fillLevel)
                let baseY = 0.95 - (fill * 0.90)

                // 3. 5개 지점의 파도 높이(진폭) 계산
                // +0.8씩 더해주어 물결이 왼쪽에서 오른쪽으로 자연스럽게 흐르도록 만듭니다.
                let w1 = Float(sin(time)) * 0.05
                let w2 = Float(sin(time + 0.8)) * 0.06
                let w3 = Float(sin(time + 1.6)) * 0.05
                let w4 = Float(sin(time + 2.4)) * 0.06
                let w5 = Float(sin(time + 3.2)) * 0.05

                // 💡 [Row 3] 핵심: 진짜 수면의 높이 (안전하게 0.02 ~ 0.98 사이로 가두기)
                let sy1 = min(max(baseY + w1, 0.02), 0.98)
                let sy2 = min(max(baseY + w2, 0.02), 0.98)
                let sy3 = min(max(baseY + w3, 0.02), 0.98)
                let sy4 = min(max(baseY + w4, 0.02), 0.98)
                let sy5 = min(max(baseY + w5, 0.02), 0.98)

                // 💡 [Row 2] 공기층 높이 (천장 0.0과 수면 sy 사이의 딱 중간 지점)
                // 이렇게 하면 수면이 올라가도 공기층 점들이 알아서 도망가기 때문에 절대 꼬이지 않습니다!
                let r2y1 = sy1 * 0.5
                let r2y2 = sy2 * 0.5
                let r2y3 = sy3 * 0.5
                let r2y4 = sy4 * 0.5
                let r2y5 = sy5 * 0.5

                // 💡 [Row 4] 깊은 물 높이 (수면 sy와 바닥 1.0 사이의 딱 중간 지점)
                let r4y1 = sy1 + (1.0 - sy1) * 0.5
                let r4y2 = sy2 + (1.0 - sy2) * 0.5
                let r4y3 = sy3 + (1.0 - sy3) * 0.5
                let r4y4 = sy4 + (1.0 - sy4) * 0.5
                let r4y5 = sy5 + (1.0 - sy5) * 0.5

                // 5x5 바다색 파도 그라데이션 (점 25개, 색상 25개)
                MeshGradient(
                    width: 5,
                    height: 5,
                    points: [
                        // [Row 1] 화면 맨 위 (천장)
                        SIMD2<Float>(0.0, 0.0), SIMD2<Float>(0.25, 0.0),
                        SIMD2<Float>(0.5, 0.0), SIMD2<Float>(0.75, 0.0),
                        SIMD2<Float>(1.0, 0.0),

                        // [Row 2] 공기층 (빈 공간)
                        SIMD2<Float>(0.0, r2y1), SIMD2<Float>(0.25, r2y2),
                        SIMD2<Float>(0.5, r2y3), SIMD2<Float>(0.75, r2y4),
                        SIMD2<Float>(1.0, r2y5),

                        // [Row 3] 찰랑거리는 수면 (진짜 파도)
                        SIMD2<Float>(0.0, sy1), SIMD2<Float>(0.25, sy2),
                        SIMD2<Float>(0.5, sy3), SIMD2<Float>(0.75, sy4),
                        SIMD2<Float>(1.0, sy5),

                        // [Row 4] 물속 (수면과 바닥 중간)
                        SIMD2<Float>(0.0, r4y1), SIMD2<Float>(0.25, r4y2),
                        SIMD2<Float>(0.5, r4y3), SIMD2<Float>(0.75, r4y4),
                        SIMD2<Float>(1.0, r4y5),

                        // [Row 5] 물 바닥 (항상 맨 아래에 고정)
                        SIMD2<Float>(0.0, 1.0), SIMD2<Float>(0.25, 1.0),
                        SIMD2<Float>(0.5, 1.0), SIMD2<Float>(0.75, 1.0),
                        SIMD2<Float>(1.0, 1.0),
                    ],
                    colors: [
                        // [Row 1] 투명
                        .clear, .clear, .clear, .clear, .clear,

                        // [Row 2] 투명 (수면 윗부분을 은은하게 비치게 함)
                        .clear, .clear, .clear, .clear, .clear,

                        // [Row 3] 빛을 받는 수면의 밝은 색 (섞어서 자연스럽게)
                        .b5, .b4, .b6, .b5, .b4,

                        // [Row 4] 조금 더 깊은 물 색상
                        .b3, .b2, .b4, .b3, .b2,

                        // [Row 5] 바닥의 어두운 심해 색상
                        .b1, .b1, .b1, .b1, .b1,
                    ]
                )
                .ignoresSafeArea()
            }

            // 안내 문구
            ZStack {
                Spacer()
                if !micMonitor.isWavePlaying {
                    Text("마이크에 후~ 하고 바람을 불어보세요.")
                        .font(.custom("BM kkubulim", size: 20))
                        .foregroundColor(.white)  // opacity를 따로 주므로 여기선 기본 색상만!
                        // 2. 텍스트의 불투명도를 상태 변수와 연결
                        .opacity(textOpacity)
                        // .padding(.bottom, 400)
                        .task {
                            // 3초 대기
                            try? await Task.sleep(for: .seconds(3))

                            // 3. 3초 뒤에 불투명도를 0으로 변경 (스르륵 사라지게 애니메이션 적용)
                            withAnimation(.easeInOut(duration: 1.0)) {
                                textOpacity = 0.0
                            }

                            // (선택) 글자가 완전히 사라진 후 다음 로직 실행
                            // try? await Task.sleep(for: .seconds(1))
                            // micMonitor.isWavePlaying = true
                        }
                } else {
                    fishMove(fishCount: $fishCount)
                    BreathReport(fishCount: $fishCount)
                    // retryButton(path: $path).position(x: 200, y: 670)

                }
            }
        }
        .onAppear {
            micMonitor.startMonitoring()  // 마이크 사용 시작
            fishCount += 1  // 물고기 개수 증가

            /* withAnimation(.easeInOut(duration: 3).repeatForever(autoreverses: true)) {
                isActive = true
            } */
        }
        .onDisappear {
            micMonitor.stopMonitoring()
        }
    }
}

// 사용자 정의 컬러들 (이전과 동일)
extension Color {
    static let b1 = Color(red: 3 / 255, green: 4 / 255, blue: 94 / 255)
    static let b2 = Color(red: 2 / 255, green: 62 / 255, blue: 138 / 255)
    static let b3 = Color(red: 0 / 255, green: 119 / 255, blue: 182 / 255)
    static let b4 = Color(red: 0 / 255, green: 150 / 255, blue: 199 / 255)
    static let b5 = Color(red: 0 / 255, green: 180 / 255, blue: 216 / 255)
    static let b6 = Color(red: 72 / 255, green: 202 / 255, blue: 228 / 255)
    static let b7 = Color(red: 144 / 255, green: 224 / 255, blue: 239 / 255)
    static let b8 = Color(red: 202 / 255, green: 240 / 255, blue: 248 / 255)
}

#Preview {
    SubmarineExplorationView(
        path: .constant(NavigationPath()),
        fishCount: .constant(3)
    )
}
