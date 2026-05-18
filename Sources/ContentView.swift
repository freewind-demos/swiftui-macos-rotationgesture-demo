import SwiftUI

struct ContentView: View {
    @State private var angle: Angle = .zero

    var body: some View {
        VStack(spacing: 16) {
            Image(systemName: "arrow.up.circle.fill")
                .font(.system(size: 120))
                .foregroundStyle(.indigo)
                .rotationEffect(angle)
                .gesture(
                    RotationGesture()
                        .onChanged { value in
                            angle = value
                        }
                )

            Text("当前角度 \(Int(angle.degrees))°")
                .foregroundStyle(.secondary)
        }
        .padding()
    }
}
