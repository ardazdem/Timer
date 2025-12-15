import SwiftUI

struct TimerWheelPicker: View {
    @Binding var minutes: Int
    @Binding var seconds: Int

    // Style controls
    var backgroundColor: Color = Color.clear
    var strokeColor: Color = Color(red: 0.21, green: 0.21, blue: 0.21)

    var body: some View {
        ZStack(alignment: .center) {

            // Shared background frame for BOTH pickers
            RoundedRectangle(cornerRadius: 20)
                .fill(backgroundColor)
                .frame(width: 248, height: 34)
                .offset(x: 28)

            HStack(spacing: 40) {

                // MINUTES PICKER
                Picker(selection: $minutes, label: Text("Minutes")) {
                    ForEach(0..<60) { value in
                        Text("\(value)")
                            .font(.Athletics(fontWeight: .regular, size: 24))
                            .foregroundColor(Color(red: 0.85, green: 0.85, blue: 0.85))
                            .tag(value)
                    }
                }
                .pickerStyle(.wheel)
                .background(Color.clear)
                .frame(width: 84)
                .clipped()

                // SECONDS PICKER
                Picker(selection: $seconds, label: Text("Seconds")) {
                    ForEach(0..<60) { value in
                        Text(String(format: "%02d", value))
                            .font(.Athletics(fontWeight: .regular, size: 24))
                            .foregroundColor(Color(red: 0.85, green: 0.85, blue: 0.85))
                            .tag(value)
                    }
                }
                .pickerStyle(.wheel)
                .frame(width: 84)
                .clipped()
            }

            // FIXED CENTER LABELS (do not scroll)
            HStack(spacing: 86) {
                Text("min")
                    .font(.Athletics(fontWeight: .medium, size: 24))
                    .foregroundColor(Color(red: 0.24, green: 0.24, blue: 0.24))

                Text("sec")
                    .font(.Athletics(fontWeight: .medium, size: 24))
                    .foregroundColor(Color(red: 0.24, green: 0.24, blue: 0.24))
            }
            .offset(x: 58)
            
            RoundedRectangle(cornerRadius: 20)
                .fill(Color.clear)
                .overlay(
                    RoundedRectangle(cornerRadius: 20)
                        .stroke(Color.black.opacity(0.5), lineWidth: 4)
                        .blur(radius: 6)
                        .offset(x: 3, y: 4)
                        .mask(
                            RoundedRectangle(cornerRadius: 20)
                                .fill(
                                    LinearGradient(
                                        colors: [.black, .clear],
                                        startPoint: .top,
                                        endPoint: .bottom
                                )
                            )))
                .overlay(
                    RoundedRectangle(cornerRadius: 20)
                        .stroke(strokeColor, lineWidth: 1))
                .frame(width: 248, height: 34)
                .offset(x: 28)

        }
        .frame(height: 160)
        .offset(x: -24)
    }
}

