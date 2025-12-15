import SwiftUI
import AudioToolbox

struct IconSlider: View {
    @Binding var value: Int
    let range: ClosedRange<Int>

    @State private var dragX: CGFloat? = nil
    @State private var lastHapticValue: Int? = nil

    // Styling
    var trackColor: Color = Color(red: 0.24, green: 0.24, blue: 0.24)
    var thumbColor: Color = Color(red: 0.13, green: 0.13, blue: 0.13)
    var icon: String = "cup"

    var body: some View {
        GeometryReader { geo in
            let width = geo.size.width
            let thumbWidth: CGFloat = 64
            let stepCount = CGFloat(range.count - 1)
            let stepWidth = width / stepCount
            let stepIndex = CGFloat(value - range.lowerBound)
            let snappedX = min(max(0, stepIndex * stepWidth - thumbWidth / 2), width - thumbWidth)
            let thumbX = dragX ?? snappedX

            ZStack(alignment: .leading) {

                // TRACK
                Capsule()
                    .fill(trackColor)
                    .frame(height: 2)

                // THUMB
                HStack(spacing: 4) {
                    Image(icon)
                        .resizable()
                        .frame(width: 20, height: 20)
                    Text("\(value)")
                        .font(.Athletics(fontWeight: .medium, size: 16))
                }
                .foregroundColor(.white)
                .padding(.horizontal, 16)
                .padding(.vertical, 8)
                .frame(width: thumbWidth, height: 36)
                .background(
                    RoundedRectangle(cornerRadius: 18)
                        .fill(thumbColor)
                        // INNER SHADOW
                        .overlay(
                            RoundedRectangle(cornerRadius: 18)
                                .stroke(Color.black.opacity(0.4), lineWidth: 4)
                                .blur(radius: 4)
                                .offset(x: 2, y: 4)
                                .mask(
                                    RoundedRectangle(cornerRadius: 18)
                                        .fill(
                                            LinearGradient(
                                                colors: [.black, .clear],
                                                startPoint: .top,
                                                endPoint: .bottom
                                            )
                                        )
                                )
                        )
                )
                // STROKE
                .overlay(
                    RoundedRectangle(cornerRadius: 18)
                        .stroke(Color(red: 0.21, green: 0.21, blue: 0.21), lineWidth: 1)
                )
                .cornerRadius(18)
                .offset(x: thumbX)
                .animation(.interactiveSpring(response: 0.18, dampingFraction: 1.0, blendDuration: 0.05), value: thumbX)
                .gesture(
                    DragGesture()

                        // Smooth continuous movement
                        .onChanged { gesture in
                            let clampedX = min(max(gesture.location.x - thumbWidth / 2, 0), width - thumbWidth)
                            dragX = clampedX

                            let rawIndex = (clampedX + thumbWidth / 2) / stepWidth
                            let newIndex = Int(round(rawIndex))
                            let newValue = min(max(range.lowerBound + newIndex, range.lowerBound), range.upperBound)
                            if newValue != value {
                                value = newValue
                                if lastHapticValue != newValue {
                                    triggerTickFeedback()
                                    lastHapticValue = newValue
                                }
                            }
                        }

                     
                    // Native snap-on-release
                    .onEnded { gesture in
                        // Soft velocity snap (reduced influence)
                        let current = min(max(gesture.location.x - thumbWidth / 2, 0), width - thumbWidth)
                        let predicted = min(max(gesture.predictedEndLocation.x - thumbWidth / 2, 0), width - thumbWidth)

                        // Blend 80% current position + 20% velocity
                        let blendedX = (current * 0.8) + (predicted * 0.2)

                        let rawIndex = (blendedX + thumbWidth / 2) / stepWidth
                        let newIndex = Int(round(rawIndex))

                        value = min(max(range.lowerBound + newIndex, range.lowerBound), range.upperBound)

                        withAnimation(.interactiveSpring(response: 0.22, dampingFraction: 1.0, blendDuration: 0.05)) {
                            dragX = nil
                        }

                        lastHapticValue = nil
                    }
                )
            }
        }
        .frame(height: 40)
    }
    
    private func triggerTickFeedback() {
        // Haptic tick
        let generator = UIImpactFeedbackGenerator(style: .light)
        generator.prepare()
        generator.impactOccurred()

        // System tick sound
        AudioServicesPlaySystemSound(1306)
    }
}
