import SwiftUI

struct retryButton: View {
    @Binding var path: NavigationPath

    var body: some View {
        Button("처음부터 다시") {
            path = NavigationPath()
        }

        .font(.custom("Pretendard-SemiBold", size: 20))
        .foregroundStyle(.black)
        .padding(EdgeInsets(top: 14, leading: 40, bottom: 14, trailing: 40))  // 1. 글자 주변에 적당한 내부 여백을 줍니다.
        .background(.white.opacity(0.7))
        // .background(Color(.white).opacity(0.1))
        .cornerRadius(30)  // 3. 모서리를 예쁘게 둥글게 깎습니다. */
        .overlay(
            RoundedRectangle(cornerRadius: 30)
                .stroke(.black.opacity(0.1), lineWidth: 1)
        )
        .shadow(color: .black.opacity(0.2), radius: 10, x: 0, y: 10)
    }
}
