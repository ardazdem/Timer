import SwiftUI

struct ContentView: View {
    @StateObject var vm = TimerViewModel()

    var body: some View {
        ZStack {
            if vm.selectedMethod == nil {
                MethodSelectionView(vm: vm)
                    .transition(.move(edge: .leading))
                    .zIndex(0)
            } else {
                MergedTimerView(vm: vm, method: vm.selectedMethod!)
                    .transition(.move(edge: .trailing))
                    .zIndex(1)
            }
        }
        .animation(.easeInOut(duration: 0.35), value: vm.selectedMethod)
    }
}

#Preview {
    ContentView()
}
