import Combine
import SwiftUI

struct FishData: Identifiable, Equatable {
    let id = UUID()
    var x: CGFloat
    var y: CGFloat
    var imageName: String
    var isFlipped: Bool = false
}

struct fishMove: View {
    @Binding var fishCount: Int  // 부모 뷰(EndView)에서 받아온 물고기 수

    // 1. 처음에는 빈 배열로 비워둡니다.
    @State private var fishes: [FishData] = []

    // 2. 우리가 가진 원본 이미지 4개
    let sourceImages = ["f1", "f2", "f3", "f4"]

    var body: some View {
        ZStack {
            ForEach(fishes) { fish in  // SwiftUI에서 for문을 마음대로 쓸 수 없어서 그 대신 foreach 사용 -> 각각의 id를 만들어줌
                Image(fish.imageName)
                    .resizable()
                    .frame(width: 60, height: 60)
                    .position(x: fish.x, y: fish.y)
                    .scaleEffect(x: fish.isFlipped ? -1 : 1, y: 1)
                    .animation(.linear(duration: 5.0), value: fish)
            }
        }
        .onAppear {
            // 3. 애니메이션을 시작하기 전에, 물고기 배열부터 채워줍니다.
            setupFishes()

            Task {
                while !Task.isCancelled {
                    await MainActor.run {
                        // fishes 배열에 들어있는 개수(fishCount)만큼 반복해서 움직입니다.
                        for i in 0..<fishes.count {
                            let newX = CGFloat.random(in: 50...350)
                            fishes[i].isFlipped = newX < fishes[i].x
                            fishes[i].x = newX
                            fishes[i].y = CGFloat.random(in: 50...700)
                        }
                    }
                    try? await Task.sleep(nanoseconds: 5_000_000_000)
                }
            }
        }
    }

    // fishCount 숫자만큼 물고기를 만들어서 배열에 넣어주는 함수
    private func setupFishes() {
        var initialFishes: [FishData] = []

        for i in 0..<fishCount {
            // 인덱스(i)를 4로 나눈 나머지로 이미지를 배정합니다.
            let safeImageName = sourceImages[i % sourceImages.count]

            // 태어날 때의 무작위 시작 위치
            let startX = CGFloat.random(in: 50...350)
            let startY = CGFloat.random(in: 50...700)

            // 새 물고기를 만들어서 임시 배열에 추가
            initialFishes.append(
                FishData(x: startX, y: startY, imageName: safeImageName)
            )
        }

        // 완성된 배열을 화면에 그릴 진짜 변수에 덮어씌움
        fishes = initialFishes
    }
}
