import SwiftUI

/// Figma `728:2098` (normal) + `839:3395` (Enter Name state) as ONE screen with a state.
struct AddCardView: View {
    @State private var cardNumber = ""
    @State private var expiry = ""
    @State private var cvv = ""
    @State private var cardName = ""
    @State private var mode: CardMode = .numberOnly

    enum CardMode {
        case numberOnly
        case withName
    }

    var body: some View {
        PageLayout(showsBack: true, onBack: back, showsFooter: false) {
            ScrollView {
                VStack(alignment: .leading, spacing: SpacingKey.large.rawValue) {
                    AppSectionHeader(title: "Add New Card")

                    cardPlaceholder

                    modeToggle

                    VStack(spacing: SpacingKey.xLarge.rawValue) {
                        AppTextField(placeholder: "Card number", text: $cardNumber)
                            .keyboardType(.numberPad)

                        if mode == .withName {
                            AppTextField(placeholder: "Name on card", text: $cardName)
                                .withTransition()
                        }

                        HStack(spacing: SpacingKey.large.rawValue) {
                            AppTextField(placeholder: "Expiry MM/YY", text: $expiry)
                                .keyboardType(.numberPad)
                            AppTextField(placeholder: "CVV", text: $cvv)
                                .keyboardType(.numberPad)
                        }
                    }

                    AppButton(title: "Add card", tone: .primary, size: .large) {}
                }
                .padding(.vertical, SpacingKey.xLarge.rawValue)
                .padding(.horizontal, SpacingKey.screenInset.rawValue)
            }
        }
    }

    private var cardPlaceholder: some View {
        ZStack(alignment: .bottomLeading) {
            RoundedRectangle(cornerRadius: CornerRadiusToken.medium.rawValue)
                .fill(Color.buttonFill)

            Text(cardNumber.isEmpty ? "•••• •••• •••• 4242" : cardNumber)
                .font(.custom(AppFont.soraSemiBold, size: 17))
                .foregroundColor(.buttonText)
                .padding(SpacingKey.large.rawValue)
        }
        .frame(height: 180)
    }

    private var modeToggle: some View {
        HStack(spacing: SpacingKey.small.rawValue) {
            ForEach([CardMode.numberOnly, CardMode.withName], id: \.self) { option in
                AppTag(
                    label: option == .numberOnly ? "Number only" : "Enter name",
                    style: mode == option ? .fill : .border
                )
                .onTapGesture {
                    withAnimation { mode = option }
                }
            }
            Spacer()
        }
    }

    private func back() {}
}

private extension View {
    func withTransition() -> some View {
        self.transition(.move(edge: .top).combined(with: .opacity))
    }
}

#Preview("Add card — number only") {
    NavigationStack {
        AddCardView()
    }
    .environment(\.appNavigation, AppNavigation())
}

#Preview("Add card — enter name") {
    NavigationStack {
        AddCardView()
    }
    .environment(\.appNavigation, AppNavigation())
}