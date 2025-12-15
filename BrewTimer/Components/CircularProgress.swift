import SwiftUI

struct CircularProgress: View {
    var progress: Double // 0.0–1.0
    var progressColor: LinearGradient

    var body: some View {
        let safeProgress = min(max(progress, 0), 1)

        ZStack {
            // Background Track
            Circle()
                .stroke(
                    Color(red: 0.15, green: 0.15, blue: 0.15),
                    style: StrokeStyle(lineWidth: 12, lineCap: .round)
                )

            // Animated Progress Ring
            Circle()
                .trim(from: 0, to: safeProgress)
                .stroke(
                    progressColor,
                    style: StrokeStyle(lineWidth: 12, lineCap: .round)
                )
                .rotationEffect(.degrees(-90))
                .animation(.easeInOut(duration: 1.5), value: safeProgress)
        }
    }
}
