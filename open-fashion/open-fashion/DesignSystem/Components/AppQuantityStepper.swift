import SwiftUI

struct AppQuantityStepper: View {
    let quantity: Int
    var minValue = 0
    var maxValue = 99
    var onChange: (Int) -> Void = { _ in }

    var body: some View {
        HStack(spacing: SpacingKey.xSmall.rawValue) {
            stepperButton(decrement, disabled: quantity <= minValue, icon: .minus)
            Text("\(quantity)")
                .font(.custom(AppFont.tenorSans, size: 14))
                .foregroundColor(.titleActive)
                .frame(width: 24)
            stepperButton(increment, disabled: quantity >= maxValue, icon: .plus)
        }
    }

    private func increment() {
        onChange(min(quantity + 1, maxValue))
    }

    private func decrement() {
        onChange(max(quantity - 1, minValue))
    }

    private func stepperButton(_ action: @escaping () -> Void, disabled: Bool, icon: Icon) -> some View {
        Button(action: action) {
            Group {
                switch icon {
                case .minus:
                    Rectangle()
                        .fill(Color.iconInk)
                        .frame(width: 10, height: 1.5)
                case .plus:
                    ImageKey.plus.image
                        .renderingMode(.template)
                        .resizable()
                        .aspectRatio(contentMode: .fit)
                        .frame(width: 16, height: 16)
                        .foregroundColor(.iconInk)
                }
            }
            .frame(width: 24, height: 24)
            .overlay(Circle().stroke(Color.placeholderText.opacity(0.25), lineWidth: 1))
        }
        .buttonStyle(.plain)
        .disabled(disabled)
        .opacity(disabled ? 0.4 : 1)
    }

    private enum Icon {
        case minus, plus
    }
}

#Preview("AppQuantityStepper") {
    StatefulIntPreview(1) { value in
        AppQuantityStepper(quantity: value) { _ in }
    }
    .padding()
}

struct StatefulIntPreview<Value: View>: View {
    var content: (Int) -> Value

    init(_ initial: Int, @ViewBuilder content: @escaping (Int) -> Value) {
        _value = State(initialValue: initial)
        self.content = content
    }

    @State private var value: Int

    var body: some View {
        content(value)
    }
}