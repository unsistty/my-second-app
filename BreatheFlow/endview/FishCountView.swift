import SwiftUI

struct fishCountView: View {
    let title: String
    @Binding var fishCount: Int

    var body: some View {
        RoundedRectangle(cornerRadius: 20)
            .fill(.regularMaterial)
            .overlay(
                Color(red: 0 / 255, green: 180 / 255, blue: 216 / 255).opacity(
                    0.7
                )
                .cornerRadius(20)
                .blendMode(.multiply)
            )
            .glassEffect(.clear, in: .rect(cornerRadius: 20))

            .shadow(color: .gray.opacity(0.07), radius: 14, x: 0, y: 2)
            .frame(width: 280, height: 155)

            // ⭐️ 여기에 overlay를 추가해서 텍스트를 얹습니다.
            .overlay(alignment: .bottomTrailing) {
                Text("\(fishCount)")
                    .font(.custom("Pretendard-Medium", size: 100))
                    .foregroundStyle(Color.white.opacity(0.9))
                    // 너무 모서리에 딱 붙으면 안 예쁘니까 여백(padding)을 살짝 줍니다.
                    .padding(.trailing, 20)
                    .padding(.bottom, 5)
            }
            .overlay(alignment: .topLeading) {
                Text(title)
                    .font(.custom("Pretendard-Regular", size: 40))
                    .foregroundStyle(Color.white.opacity(0.7))
                    .padding()
            }
    }
}

#Preview {
    fishCountView(title: "Today", fishCount: .constant(5))
}
