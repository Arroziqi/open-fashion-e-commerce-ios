import SwiftUI

struct AppPagination: View {
    let pageCount: Int
    let currentPage: Int
    var onSelect: (Int) -> Void = { _ in }

    var body: some View {
        HStack(spacing: SpacingKey.small.rawValue) {
            ForEach(1...pageCount, id: \.self) { page in
                Button {
                    onSelect(page)
                } label: {
                    Text("\(page)")
                        .font(.custom(AppFont.tenorSans, size: 16))
                        .foregroundColor(page == currentPage ? .surfaceBright : .labelText)
                        .frame(width: 32, height: 32)
                        .background(page == currentPage ? Color.bodyText : Color.placeholderText.opacity(0.1))
                }
                .buttonStyle(.plain)
            }

            Button {
                onSelect(min(currentPage + 1, pageCount))
            } label: {
                ImageKey.forward.image
                    .renderingMode(.template)
                    .resizable()
                    .aspectRatio(contentMode: .fit)
                    .frame(width: 24, height: 24)
                    .foregroundColor(.iconInk)
            }
            .disabled(currentPage == pageCount)
            .buttonStyle(.plain)
        }
    }
}

#Preview("AppPagination") {
    AppPagination(pageCount: 5, currentPage: 1)
        .padding()
}