import SwiftUI

struct BreathReport: View {

    @Binding var fishCount: Int

    var body: some View {
        ZStack {
            Text("Breath by Breath")
                .font(.custom("Pretendard-Medium", size: 19))
                .position(x: 120, y: 105)
                .foregroundStyle(Color.white.opacity(0.8))

            backgroundRectangle().position(x: 200, y: 380)

            fishCountView(title: "Today", fishCount: $fishCount).position(
                x: 200,
                y: 280
            )
            fishCountView(title: "Total", fishCount: $fishCount).position(
                x: 200,
                y: 480
            )
        }
    }
}

#Preview {
    BreathReport(fishCount: .constant(20))
}
