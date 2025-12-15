import SwiftUI

struct MethodSelectionView: View {
    @ObservedObject var vm: TimerViewModel

    var body: some View {
        VStack(alignment: .leading, spacing: 108) {
            Text("select brewing method")
                .font(.Athletics(fontWeight: .medium, size: 16))
                .foregroundColor(.white)
                .padding(.top, 32)
                .padding(.leading, 32)
            

            ScrollView {
                ForEach(brewMethods) { method in
                    Button {
                        vm.selectedMethod = method
                        vm.minutes = method.defaultMinutes
                        vm.seconds = method.defaultSeconds
                    } label: {
                        VStack(spacing: 12) {

                            HStack(spacing: 16) {
                                ZStack {
                                    Circle()
                                        .fill(Color(red: 0.10, green: 0.10, blue: 0.10))
                                        .frame(width: 72, height: 72)
                                    
                                    Circle()
                                        .stroke(Color(red: 0.13, green: 0.13, blue: 0.13), lineWidth: 1)
                                        .frame(width: 72, height: 72)

                                    Image(method.image)
                                        .resizable()
                                        .frame(width: 72, height: 72)
                                }

                                Spacer()

                                Text(method.name)
                                    .foregroundColor(.white)
                                    .font(.Athletics(fontWeight: .medium, size: 30))
                            }
                            .padding(.horizontal, 32)

                            Rectangle()
                                .fill(Color(red: 0.20, green: 0.20, blue: 0.20))
                                .frame(height: 1)
                        }
                    }
                }
            }
        }
        .background(Color(red: 0.06, green: 0.05, blue: 0.06).ignoresSafeArea())
    }
}
