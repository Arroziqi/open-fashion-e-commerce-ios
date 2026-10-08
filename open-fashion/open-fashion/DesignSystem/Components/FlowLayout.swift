import SwiftUI

struct FlowLayout: Layout {
    var spacing: CGFloat = 8

    func sizeThatFits(proposal: ProposedViewSize, subviews: Subviews, cache: inout ()) -> CGSize {
        let result = calculateLayout(proposal, subviews)
        return result.size
    }

    func placeSubviews(in bounds: CGRect, proposal: ProposedViewSize, subviews: Subviews, cache: inout ()) {
        let result = calculateLayout(proposal, subviews)
        var currentX = bounds.minX
        var currentY = bounds.minY

        for (index, subview) in subviews.enumerated() {
            let pos = result.positions[index]
            subview.place(at: CGPoint(x: currentX + pos.x, y: currentY + pos.y), proposal: .unspecified)
        }
    }

    struct LayoutResult {
        var size: CGSize = .zero
        var positions: [CGPoint] = []
    }

    func calculateLayout(_ proposal: ProposedViewSize, _ subviews: Subviews) -> LayoutResult {
        var positions: [CGPoint] = []
        positions.reserveCapacity(subviews.count)

        let maxWidth = proposal.width ?? .infinity
        var currentX: CGFloat = 0
        var currentY: CGFloat = 0
        var maxHeightInRow: CGFloat = 0
        var totalHeight: CGFloat = 0

        for subview in subviews {
            let size = subview.sizeThatFits(.unspecified)
            if currentX + size.width > maxWidth && currentX > 0 {
                currentY += maxHeightInRow + spacing
                currentX = 0
                maxHeightInRow = 0
            }
            positions.append(CGPoint(x: currentX, y: currentY))
            currentX += size.width
            if currentX + (subviews.count > positions.count ? 0 : 0) > 0 {
                // spacing between items
            }
            currentX += spacing
            maxHeightInRow = max(maxHeightInRow, size.height)
            totalHeight = currentY + maxHeightInRow
        }

        return LayoutResult(size: CGSize(width: maxWidth == .infinity ? currentX - (positions.isEmpty ? 0 : spacing) : maxWidth, height: totalHeight), positions: positions)
    }
}