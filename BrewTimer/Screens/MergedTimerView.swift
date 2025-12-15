import SwiftUI
import AudioToolbox

struct MergedTimerView: View {
    @ObservedObject var vm: TimerViewModel
    let method: BrewMethod

    private var isSetupMode: Bool {
        vm.timeRemaining == 0 && !vm.isRunning && !vm.didFinish
    }

    private var isPaused: Bool {
        !vm.isRunning && vm.timeRemaining > 0
    }

    private var timerTextColor: Color {
        isPaused
            ? Color(red: 0.29, green: 0.22, blue: 0.15)
            : .white
    }

    // Only return a LinearGradient here, no view modifiers!
    private var progressGradient: LinearGradient {
        if isPaused {
            // Paused state gradient
            return LinearGradient(
                gradient: Gradient(colors: [
                    Color(red: 0.29, green: 0.22, blue: 0.15),
                    Color(red: 0.40, green: 0.28, blue: 0.16)
                ]),
                startPoint: .leading,
                endPoint: .trailing
            )
        } else {
            // Running state gradient
            return LinearGradient(
                gradient: Gradient(colors: [
                    Color(red: 0.39, green: 0.16, blue: 0.06),
                    Color(red: 0.82, green: 0.59, blue: 0.27)
                ]),
                startPoint: .leading,
                endPoint: .trailing
            )
        }
    }

    var body: some View {
        VStack(spacing: 32) {
            headerSection

            Spacer()
            ZStack {
                Rectangle()
                    .fill(Color(red: 0.10, green: 0.10, blue: 0.10))
                    .cornerRadius(32)
                    .frame(height: 440)
                    .padding(.horizontal, 24)
                    .padding(.bottom, 72)
                    .overlay(RoundedRectangle(cornerRadius: 32)
                        .stroke(Color(red: 0.13, green: 0.13, blue: 0.13), lineWidth: 2)
                        .padding(.horizontal, 24)
                        .padding(.bottom, 72))

                VStack(spacing: 24) {

                    ZStack {
                        // Setup Mode
                        TimerWheelPicker(
                            minutes: $vm.minutes,
                            seconds: $vm.seconds
                        )
                        .padding(.top, 72)
                        .opacity(isSetupMode ? 1 : 0)
                        .animation(.easeInOut(duration: 0.35), value: isSetupMode)
                        .allowsHitTesting(isSetupMode)
                        // Active Timer Mode
                        ZStack {
                            Circle()
                                .fill(Color(red: 0.10, green: 0.10, blue: 0.10))
                                .frame(width: 284, height: 284)
                                .shadow(color: .black.opacity(0.5), radius: 8, x: 4, y: 4)
                                .shadow(color: .white.opacity(0.08), radius: 8, x: -4, y: -4)

                            // Animation is applied here, not in the property
                            CircularProgress(progress: vm.progress, progressColor: progressGradient)
                                .frame(width: 248, height: 248)
                                .animation(.easeInOut(duration: 0.35), value: isPaused)

                            Text(timeString(vm.timeRemaining))
                                .foregroundColor(timerTextColor)
                                .font(.Athletics(fontWeight: .regular, size: 36))
                                .monospacedDigit()
                                .animation(.easeInOut(duration: 0.35), value: timerTextColor)
                        }
                        .frame(height: 160)
                        .padding(.top, 96)
                        .opacity((!isSetupMode && !vm.didFinish) ? 1 : 0)
                        .animation(.easeInOut(duration: 0.35), value: isSetupMode)
                        .allowsHitTesting(!isSetupMode && !vm.didFinish)
                        //Complete Timer Mode
                        ZStack {
                            Circle()
                                .fill(Color(red: 0.10, green: 0.10, blue: 0.10))
                                .frame(width: 284, height: 284)
                                .shadow(color: .black.opacity(0.5), radius: 8, x: 4, y: 4)
                                .shadow(color: .white.opacity(0.08), radius: 8, x: -4, y: -4)
                            Circle()
                                .stroke(
                                    LinearGradient(
                                        gradient: Gradient(colors: [
                                            Color(red: 0.92, green: 0.69, blue: 0.30),
                                            Color(red: 0.64, green: 0.44, blue: 0.16)
                                        ]),
                                        startPoint: .topLeading,
                                        endPoint: .bottomTrailing
                                    ),
                                    lineWidth: 16
                                )
                                .frame(width: 248, height: 248)
                                .shadow(color: .yellow.opacity(0.2), radius: 12, x: 0, y: 8)
                            Text("Enjoy!")
                                .font(.Athletics(fontWeight: .bold, size: 36))
                                .foregroundColor(.white)
                                .shadow(color: .black.opacity(0.18), radius: 4, x: 0, y: 2)
                        }
                        .frame(height: 160)
                        .padding(.top, 96)
                        .opacity(vm.didFinish ? 1 : 0)
                        .animation(.easeInOut(duration: 0.35), value: vm.didFinish)
                        .allowsHitTesting(vm.didFinish)
                    }
                    Spacer()

                    if isSetupMode {
                        HStack(spacing: 24) {
                            Button("Cancel", action: vm.cancelSetup)
                                .font(.Athletics(fontWeight: .medium, size: 16))
                                .foregroundColor(Color(red: 0.53, green: 0.53, blue: 0.53))
                                .padding(.vertical, 14)
                                .frame(minWidth: 72, maxWidth: 72)
                                .frame(height: 72)
                                .background(Color(red: 0.15, green: 0.15, blue: 0.15))
                                .cornerRadius(36)
                            Spacer()
                            Button("Start", action: vm.startTimer)
                                .font(.Athletics(fontWeight: .medium, size: 16))
                                .foregroundColor(Color(red: 0.30, green: 0.62, blue: 0.35))
                                .padding(.vertical, 14)
                                .frame(minWidth: 72, maxWidth: 72)
                                .frame(height: 72)
                                .background(Color(red: 0.09, green: 0.23, blue: 0.11))
                                .cornerRadius(36)
                        }
                        .padding(.horizontal, 48)
                        .padding(.bottom, 96)
                    }
                    else if vm.didFinish {
                        HStack(spacing: 24) {
                            Button("Back", action: {
                                vm.cancelSetup()
                            })
                            .font(.Athletics(fontWeight: .medium, size: 16))
                            .foregroundColor(Color(red: 0.53, green: 0.53, blue: 0.53))
                            .padding(.vertical, 14)
                            .frame(minWidth: 72, maxWidth: 72)
                            .frame(height: 72)
                            .background(Color(red: 0.15, green: 0.15, blue: 0.15))
                            .cornerRadius(36)
                            Spacer()
                            Button("Repeat", action: {
                                vm.startTimer()
                            })
                            .font(.Athletics(fontWeight: .medium, size: 16))
                            .foregroundColor(Color(red: 0.93, green: 0.65, blue: 0.38))
                            .padding(.vertical, 14)
                            .frame(minWidth: 72, maxWidth: 72)
                            .frame(height: 72)
                            .background(Color(red: 0.29, green: 0.22, blue: 0.15))
                            .cornerRadius(36)
                        }
                        .padding(.horizontal, 48)
                        .padding(.bottom, 96)
                    }
                    else {
                        HStack(spacing: 24) {
                            Button("Cancel", action: vm.cancel)
                                .font(.Athletics(fontWeight: .medium, size: 16))
                                .foregroundColor(Color(red: 0.53, green: 0.53, blue: 0.53))
                                .padding(.vertical, 14)
                                .frame(minWidth: 72, maxWidth: 72)
                                .frame(height: 72)
                                .background(Color(red: 0.15, green: 0.15, blue: 0.15))
                                .cornerRadius(36)
                            Spacer()
                            Button(vm.isRunning ? "Pause" : "Resume") {
                                vm.isRunning ? vm.pause() : vm.resume()
                            }
                            .font(.Athletics(fontWeight: .medium, size: 16))
                            .foregroundColor(Color(red: 0.93, green: 0.65, blue: 0.38))
                            .padding(.vertical, 14)
                            .frame(minWidth: 72, maxWidth: 72)
                            .frame(height: 72)
                            .background(Color(red: 0.29, green: 0.22, blue: 0.15))
                            .cornerRadius(36)
                        }
                        .padding(.horizontal, 48)
                        .padding(.bottom, 96)
                    }
                }
            }
            
        }
        .background(
            Color(red: 0.06, green: 0.05, blue: 0.06)
                .ignoresSafeArea()
        )
    }

    private var headerSection: some View {
        VStack(spacing: 24) {
            HStack {
                VStack(alignment: .leading, spacing: 12) {
                    Text(method.name)
                        .font(.Athletics(fontWeight: .bold, size: 32))
                        .foregroundColor(.white)

                    VStack(alignment: .leading, spacing: 16) {
                        ratioRow(
                            icon: "coffee",
                            text: "\(method.coffeePerCup * vm.cups)g \(method.grindSize)"
                        )

                        ratioRow(
                            icon: "water",
                            text: "\(method.waterPerCup * vm.cups)mL"
                        )
                    }
                }

                Spacer()

                ZStack {
                    Circle()
                        .fill(Color(red: 0.10, green: 0.10, blue: 0.10))
                        .frame(width: 128, height: 128)

                    Circle()
                        .stroke(Color(red: 0.13, green: 0.13, blue: 0.13), lineWidth: 2)
                        .frame(width: 128, height: 128)

                    Image(method.image)
                        .resizable()
                        .frame(width: 128, height: 128)
                }
            }

            IconSlider(
                value: $vm.cups,
                range: method.cupRange,
                icon: "cup"
            )
            .frame(height: 44)
        }
        .padding(.horizontal, 28)
        .padding(.top, 32)
    }

    private func ratioRow(icon: String, text: String) -> some View {
        HStack(spacing: 8) {
            Image(icon)
                .resizable()
                .frame(width: 20, height: 20)

            Text(text)
                .foregroundColor(.white)
                .font(.Athletics(fontWeight: .medium, size: 16))
        }
    }

    private func timeString(_ seconds: Int) -> String {
        let m = seconds / 60
        let s = seconds % 60
        return String(format: "%d:%02d", m, s)
    }
}
