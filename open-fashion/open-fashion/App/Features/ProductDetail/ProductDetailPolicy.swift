import SwiftUI

// MARK: - Collapsible policy list

/// A collapsible policy entry: leading icon, title, and body copy.
struct PolicyItem: Identifiable {
    let id: String
    let icon: ImageKey
    let title: String
    let body: String
}

extension ProductDetailView {
    var policySection: some View {
        VStack(alignment: .leading, spacing: SpacingKey.large.rawValue) {
            sectionHeading("Policy")

            VStack(spacing: 0) {
                ForEach(policyItems) { item in
                    policyRow(item)
                }
            }
            .background(Color.surface)
            .clipShape(RoundedRectangle(cornerRadius: CornerRadiusToken.medium.rawValue))
        }
        .padding(.horizontal, SpacingKey.screenInset.rawValue)
    }

    func policyRow(_ item: PolicyItem) -> some View {
        let expanded = expandedPolicies.contains(item.id)
        return VStack(alignment: .leading, spacing: 0) {
            Button {
                withAnimation(.easeInOut(duration: 0.2)) {
                    togglePolicy(item.id)
                }
            } label: {
                HStack(spacing: SpacingKey.medium.rawValue) {
                    item.icon.image
                        .renderingMode(.template)
                        .resizable()
                        .aspectRatio(contentMode: .fit)
                        .frame(width: 24, height: 24)
                        .foregroundColor(.iconInk)
                    Text(item.title)
                        .appFont(.bodyMedium)
                        .foregroundColor(.titleActive)
                    Spacer()
                    (expanded ? ImageKey.up : ImageKey.down).image
                        .renderingMode(.template)
                        .resizable()
                        .aspectRatio(contentMode: .fit)
                        .frame(width: 20, height: 20)
                        .foregroundColor(.iconInk)
                }
                .padding()
                .contentShape(Rectangle())
            }
            .buttonStyle(.plain)

            if expanded {
                Text(item.body)
                    .appFont(.bodyMedium)
                    .foregroundColor(.labelText)
                    .fixedSize(horizontal: false, vertical: true)
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .padding(.horizontal)
                    .padding(.bottom)
            }
        }
        .overlay(Rectangle().fill(Color.dividerLine).frame(height: 1), alignment: .bottom)
    }

    var policyItems: [PolicyItem] {
        [
            PolicyItem(
                id: "shipping",
                icon: .shipping,
                title: "Free Flat Rate Shipping",
                body: "Standard delivery arrives 3 - 5 days after your order is confirmed."
            ),
            PolicyItem(
                id: "cod",
                icon: .tag,
                title: "COD Policy",
                body: "Pay in cash when your order arrives at your doorstep. Available for orders within the supported service area."
            ),
            PolicyItem(
                id: "return",
                icon: .refresh,
                title: "Return Policy",
                body: "Return eligible items within 30 days of delivery in their original condition for a full refund."
            )
        ]
    }
}
