import SwiftUI

struct boat: View {
    @State private var dragOffset = CGSize.zero
    @Binding var isSubmarineShown: Bool

    var body: some View {
        boatView
    }

    private var boatView: some View {
        VStack {
            Spacer()
            Image("submarine")
                .resizable()
                .scaledToFit()  // 가로 세로 비율 유지해서 주어진 공간 안에 찰 수 있도록
                .frame(width: 150, height: 200)
                .offset(y: dragOffset.height)
                .gesture(
                    DragGesture()
                        .onChanged({ value in
                            // self.dragOffset = value.translation
                            dragOffset = value.translation
                        })
                        .onEnded { value in  // 다시 돌아가게 함
                            if value.translation.height < -500 {
                                withAnimation(.easeOut(duration: 0.5)) {
                                    dragOffset.height = -1000
                                    isSubmarineShown = true
                                    dragOffset = .zero
                                }
                            } else {
                                withAnimation(.spring()) {
                                    dragOffset = .zero
                                }
                            }

                        }
                )
                .padding(.bottom, 240)
        }
    }

}
