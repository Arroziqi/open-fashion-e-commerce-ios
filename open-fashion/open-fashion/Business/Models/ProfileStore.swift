import Combine
import Foundation

// MARK: - Address

struct Address: Identifiable, Hashable {
    let id: UUID
    var label: String
    var fullName: String
    var phone: String
    var line: String
    var city: String

    init(
        id: UUID = UUID(),
        label: String = "Home",
        fullName: String,
        phone: String,
        line: String,
        city: String
    ) {
        self.id = id
        self.label = label
        self.fullName = fullName
        self.phone = phone
        self.line = line
        self.city = city
    }

    var summary: String { "\(line), \(city)" }
}

// MARK: - Delivery

enum DeliveryOption: String, CaseIterable, Identifiable {
    case standard
    case express
    case sameDay

    var id: String { rawValue }

    var title: String {
        switch self {
        case .standard: return "Standard"
        case .express: return "Express"
        case .sameDay: return "Same Day"
        }
    }

    var detail: String {
        switch self {
        case .standard: return "3 - 5 days"
        case .express: return "1 - 2 days"
        case .sameDay: return "Today, before 9 PM"
        }
    }

    var cost: Double {
        switch self {
        case .standard: return 0
        case .express: return 8
        case .sameDay: return 15
        }
    }

    var icon: ImageKey {
        switch self {
        case .standard: return .truck
        case .express: return .shipping
        case .sameDay: return .doorToDoor
        }
    }
}

// MARK: - Payment

enum PaymentMethod: String, CaseIterable, Identifiable {
    case card
    case bankTransfer
    case cod

    var id: String { rawValue }

    var title: String {
        switch self {
        case .card: return "Credit / Debit Card"
        case .bankTransfer: return "Bank Transfer"
        case .cod: return "Cash on Delivery"
        }
    }
}

// MARK: - Store

@MainActor
final class ProfileStore: ObservableObject {
    nonisolated static let shared: ProfileStore = MainActor.assumeIsolated { ProfileStore() }

    @Published var fullName: String = ""
    @Published var email: String = ""
    @Published var phone: String = ""
    @Published var gender: String = ""
    @Published var avatarData: Data?

    @Published var addresses: [Address] = []
    @Published var preferredPayment: PaymentMethod = .card

    func update(fullName: String, email: String, phone: String, gender: String, avatarData: Data?) {
        self.fullName = fullName
        self.email = email
        self.phone = phone
        self.gender = gender
        self.avatarData = avatarData
    }

    func addAddress(_ address: Address) {
        addresses.append(address)
    }

    func removeAddress(id: UUID) {
        addresses.removeAll { $0.id == id }
    }
}
