import SwiftUI
import Combine
import AudioToolbox

class TimerViewModel: ObservableObject {

    // Public State

    @Published var selectedMethod: BrewMethod?
    @Published var cups: Int = 1

    @Published var minutes: Int = 0
    @Published var seconds: Int = 0

    @Published var isRunning: Bool = false
    @Published var timeRemaining: Int = 0
    @Published var didFinish: Bool = false

    //  Private Timer State

    private var timerCancellable: AnyCancellable?
    private var startDate: Date?
    private var totalDuration: Int = 0
    private var pausedRemaining: Int?

    //  Derived Values

    var totalTime: Int {
        minutes * 60 + seconds
    }

    var progress: Double {
        guard totalDuration > 0 else { return 0 }
        return 1.0 - Double(timeRemaining) / Double(totalDuration)
    }

    //  Timer Controls

    func startTimer() {
        let duration = totalTime
        guard duration > 0 else { return }

        didFinish = false
        totalDuration = duration
        timeRemaining = duration
        startDate = Date()
        pausedRemaining = nil
        isRunning = true

        startTicking()
    }

    func pause() {
        guard isRunning else { return }

        isRunning = false
        pausedRemaining = timeRemaining
        timerCancellable?.cancel()
    }

    func resume() {
        guard !isRunning, let remaining = pausedRemaining else { return }

        timeRemaining = remaining
        startDate = Date()
        isRunning = true

        startTicking()
    }

    func cancel() {
        timerCancellable?.cancel()
        timerCancellable = nil

        isRunning = false
        didFinish = false
        timeRemaining = 0
        totalDuration = 0
        pausedRemaining = nil
        startDate = nil
    }
    
    func cancelSetup() {
        cancel()   // stop timer stuff
        selectedMethod = nil
    }

    //  Timer Engine

    private func startTicking() {
        timerCancellable?.cancel()

        timerCancellable = Timer
            .publish(every: 1, on: .main, in: .common)
            .autoconnect()
            .sink { [weak self] _ in
                guard let self else { return }

                if self.timeRemaining > 0 {
                    self.timeRemaining -= 1
                } else {
                    self.finish()
                }
            }
    }

    private func finish() {
        isRunning = false
        didFinish = true
        AudioServicesPlaySystemSound(1004)
        timerCancellable?.cancel()
        timerCancellable = nil
    }
}
