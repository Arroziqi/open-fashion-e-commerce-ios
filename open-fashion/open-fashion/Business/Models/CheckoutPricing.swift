import Foundation

/// Promo codes the demo store accepts.
enum PromoCode: String, CaseIterable, Hashable {
    case open10 = "OPEN10"

    /// Ignores case and surrounding spaces; unknown codes return `nil`.
    init?(code: String) {
        self.init(rawValue: code.trimmingCharacters(in: .whitespacesAndNewlines).uppercased())
    }

    /// Share of the subtotal taken off, from 0 to 1.
    var rate: Double {
        switch self {
        case .open10: return 0.10
        }
    }
}

/// The one place order totals are worked out. Checkout and the receipt both
/// read from it, so the two screens can never disagree.
struct CheckoutPricing: Hashable {
    let subtotal: Double
    let delivery: DeliveryOption
    var promo: PromoCode?

    var deliveryCost: Double { delivery.cost }

    /// Rounded to whole cents. Delivery is never discounted.
    var discount: Double {
        guard let promo else { return 0 }
        return (subtotal * promo.rate * 100).rounded() / 100
    }

    var total: Double { subtotal - discount + deliveryCost }
}

/// Snapshot handed to the success screen, taken before the cart is cleared.
struct OrderReceipt: Hashable {
    let items: [CartItem]
    let pricing: CheckoutPricing
}
