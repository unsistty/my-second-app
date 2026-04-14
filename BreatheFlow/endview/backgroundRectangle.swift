import SwiftUI

struct backgroundRectangle: View {
    var body: some View {
        RoundedRectangle(cornerRadius: 45)
            .fill(.regularMaterial.opacity(0.3))
            .frame(width: 350, height: 490)

            .overlay(
                RoundedRectangle(cornerRadius: 45)
                    .stroke(
                        AngularGradient(
                            colors: [
                                .clear,  // 위
                                .white.opacity(0.8),  // 왼쪽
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
            )
            .glassEffect(.clear, in: .rect(cornerRadius: 45))
            .shadow(color: .black.opacity(0.1), radius: 10, x: 0, y: 10)

    }
}

#Preview {
    backgroundRectangle()
}
