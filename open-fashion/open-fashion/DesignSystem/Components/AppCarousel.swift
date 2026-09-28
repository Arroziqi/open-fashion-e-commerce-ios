import SwiftUI

/// Paging carousel that auto-advances every `interval` seconds (default 5)
/// and loops back to the first page. Swiping pauses the timer until the next
/// page settles, so manual interaction is never fought by autoplay.
struct AppCarousel<Page: Identifiable, Content: View>: View {
    static var defaultInterval: TimeInterval { 5 }

    let pages: [Page]
    var interval: TimeInterval = AppCarousel.defaultInterval
    var animationDuration: TimeInterval = 0.6
    var showsIndicator: Bool = true
    var indicatorAlignment: Alignment = .bottom
    @ViewBuilder var content: (Page) -> Content

    @State private var currentID: Page.ID?
    @State private var isInteracting = false

    var body: some View {
        scroller
            .frame(maxWidth: .infinity, maxHeight: .infinity)
            .overlay(alignment: indicatorAlignment) {
                if showsIndicator {
                    AppCarouselIndicator(count: pages.count, current: currentIndex) { go(to: $0) }
                }
            }
            .task(id: pages.count) {
                guard currentID == nil else { return }
                currentID = pages.first?.id
            }
            .task(id: currentID) {
                try? await Task.sleep(for: .seconds(interval))
                guard !Task.isCancelled, !isInteracting else { return }
                advance()
            }
            .onScrollPhaseChange { _, phase in
                isInteracting = phase != .idle
            }
    }

    private var scroller: some View {
        ScrollView(.horizontal) {
            LazyHStack(spacing: 0) {
                ForEach(pages) { page in
                    content(page)
                        .containerRelativeFrame(.horizontal)
                }
            }
            .scrollTargetLayout()
        }
        .scrollTargetBehavior(.paging)
        .scrollPosition(id: $currentID, anchor: .center)
        .scrollIndicators(.hidden)
    }

    // MARK: - Paging

    private var currentIndex: Int {
        pages.firstIndex { $0.id == currentID } ?? 0
    }

    private func advance() {
        guard !pages.isEmpty else { return }
        let next = currentID == nil ? 0 : (currentIndex + 1) % pages.count
        withAnimation(.smooth(duration: animationDuration)) {
            currentID = pages[next].id
        }
    }

    private func go(to index: Int) {
        guard pages.indices.contains(index) else { return }
        withAnimation(.smooth(duration: animationDuration)) {
            currentID = pages[index].id
        }
    }
}

#Preview("AppCarousel") {
    AppCarousel(pages: CarouselPreviewSlide.samples, interval: 2) { slide in
        VStack {
            Text(slide.label)
            Spacer()
        }
        .frame(maxHeight: .infinity)
        .background(Color.primary.opacity(Double(slide.id + 1) * 0.25))
    }
    .frame(height: 600)
}

private struct CarouselPreviewSlide: Identifiable {
    let id: Int
    let label: String

    static let samples = [
        CarouselPreviewSlide(id: 0, label: "Luxury"),
        CarouselPreviewSlide(id: 1, label: "Autumn"),
        CarouselPreviewSlide(id: 2, label: "Accessories")
    ]
}
