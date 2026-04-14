/* import SwiftUI

struct BreathEndText: View {
    var body: some View {
        RoundedRectangle(cornerRadius: 10)
            .stroke(
                AngularGradient(
                    colors: [
                        .clear, // 위
                        .white.opacity(0.8), // 왼쪽
                        .clear,
                        .white.opacity(0.8),
                        .clear,
                    ],
                    center: .center,
                    // 약간 틀어서 정확히 모서리에 맞추고 싶다면 각도 조절!
                    angle: .degrees(-40)
                ),
                lineWidth: 0.9
            )
                    
            .overlay() {
                Text("수고하셨습니다!\n심호흡 기록을 보러 이동합니다..")
                    .font(.custom("Pretenpard", size: 14))
                    .foregroundColor(.white)
            }
            .glassEffect(.clear, in: .rect(cornerRadius: 10))
            .frame(width: 300, height: 80)
            .shadow(color: .black.opacity(0.1), radius: 10, x: 0, y: 10)
            .position(x: 200, y: 300)
            .task {
                // 3초 대기
                try? await Task.sleep(for: .seconds(3))
            }
    }
} */
