import SwiftUI

struct BackgroundText: View {
    var body: some View {
        backgroundText
    }
    
    private var backgroundText: some View {
        Text("심호흡을 할 준비가 되었나요?\n 잠수함을 위로 올려주세요.")
            .font(.custom("BM kkubulim", size:27))
            .multilineTextAlignment(.center)
            .foregroundStyle(.white)
            .padding(.top, -90)
    }
}
