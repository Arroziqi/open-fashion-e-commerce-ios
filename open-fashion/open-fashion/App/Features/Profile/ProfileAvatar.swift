import PhotosUI
import SwiftUI

// MARK: - Avatar

extension ProfileView {
    var avatarPicker: some View {
        PhotosPicker(selection: $avatarItem, matching: .images) {
            VStack(spacing: SpacingKey.medium.rawValue) {
                ZStack {
                    avatarImage
                        .frame(width: 100, height: 100)
                        .clipShape(Circle())
                    Circle()
                        .stroke(Color.borderLine, lineWidth: 1)
                        .frame(width: 100, height: 100)
                    badge
                }
                Text("Change photo")
                    .appFont(.bodyMedium)
                    .foregroundColor(.primary)
            }
            .frame(maxWidth: .infinity)
        }
        .buttonStyle(.plain)
    }

    private var avatarImage: some View {
        Group {
            if let avatarData, let image = UIImage(data: avatarData) {
                Image(uiImage: image)
                    .resizable()
                    .scaledToFill()
            } else {
                ZStack {
                    Color.surfaceInput
                    Text(initials)
                        .appFont(.title)
                        .foregroundColor(.labelText)
                }
            }
        }
    }

    private var badge: some View {
        ImageKey.plus.image
            .renderingMode(.template)
            .resizable()
            .aspectRatio(contentMode: .fit)
            .frame(width: 14, height: 14)
            .foregroundColor(.buttonText)
            .padding(7)
            .background(Color.primary)
            .clipShape(Circle())
            .offset(x: 34, y: 34)
    }

    private var initials: String {
        let parts = fullName.split(separator: " ").prefix(2)
        let letters = parts.compactMap { $0.first }.map(String.init)
        return letters.isEmpty ? "?" : letters.joined().uppercased()
    }
}
