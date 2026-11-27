import SwiftUI

// MARK: - 15. Presentation sizing

struct SizingDemo: View {
    enum Sizing: String, Identifiable, CaseIterable {
        case form, page, fitted
        var id: Self { self }
    }

    @State private var sizing: Sizing?
    @State private var showSelfSizing = DemoCase.autoPresent

    var body: some View {
        DemoScreen(demo: .sizing, hint: "Run it on iPad to see .form, .page and .fitted differ") {
            VStack(alignment: .leading, spacing: 12) {
                VariantCaption(text: "presentationSizing — mainly iPad & Mac")
                ForEach(Sizing.allCases) { option in
                    PresentButton(".\(option.rawValue)", systemImage: "rectangle.center.inset.filled") {
                        sizing = option
                    }
                }

                VariantCaption(text: "Self-sizing — height fits the content")
                    .padding(.top, 8)
                PresentButton("Self-Sizing Sheet", systemImage: "arrow.up.and.down.square") {
                    showSelfSizing = true
                }
            }
        }
        .sheet(item: $sizing) { option in
            let content = VStack(alignment: .leading, spacing: 12) {
                SheetHeader(title: ".\(option.rawValue)", subtitle: "presentationSizing")
                Text("On iPhone, .form and .page fill the screen. .fitted sizes the sheet to its content.")
                    .foregroundStyle(.secondary)
            }
            .padding(24)

            switch option {
            case .form: content.presentationSizing(.form)
            case .page: content.presentationSizing(.page)
            case .fitted: content.presentationSizing(.fitted)
            }
        }
        .sheet(isPresented: $showSelfSizing) {
            OrderSummary()
                .selfSizingSheet()
        }
    }
}

// MARK: - Self-sizing sheet

extension View {
    /// Sizes the sheet to fit this view's height on iPhone, and to fit its content on iPad and Mac.
    func selfSizingSheet() -> some View {
        modifier(SelfSizingSheet())
    }
}

private struct SelfSizingSheet: ViewModifier {
    @State private var height: CGFloat = 0

    func body(content: Content) -> some View {
        content
            .fixedSize(horizontal: false, vertical: true)
            .onGeometryChange(for: CGFloat.self) { proxy in
                proxy.size.height
            } action: { newHeight in
                height = newHeight
            }
            .presentationDetents(height > 0 ? [.height(height)] : [.medium])
            .presentationSizing(.fitted)
    }
}

/// Content whose height changes: the sheet follows it.
private struct OrderSummary: View {
    @State private var showDetails = false
    @Environment(\.dismiss) private var dismiss

    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            HStack(spacing: 14) {
                PlaceIcon(place: .cafe, size: 52)
                VStack(alignment: .leading, spacing: 2) {
                    Text("Order Summary").font(.title2.bold())
                    Text("Harbor Coffee · Pickup in 10 min").foregroundStyle(.secondary)
                }
            }

            LabeledContent("Flat White", value: "$4.50")
            LabeledContent("Almond Croissant", value: "$3.75")

            if showDetails {
                LabeledContent("Oat milk", value: "$0.60")
                LabeledContent("Extra shot", value: "$0.90")
                LabeledContent("Tax", value: "$0.78")
                LabeledContent("Tip", value: "$1.50")
            }

            Divider()
            LabeledContent("Total", value: showDetails ? "$12.03" : "$8.25")
                .font(.headline)

            Toggle("Show details", isOn: $showDetails.animation())

            Button { dismiss() } label: {
                Text("Place Order").font(.headline).frame(maxWidth: .infinity).padding(.vertical, 6)
            }
            .buttonStyle(.borderedProminent)
            .controlSize(.large)
        }
        .padding(24)
    }
}

// MARK: - 16. Content interaction

struct ContentInteractionDemo: View {
    @State private var isPresented = DemoCase.autoPresent

    var body: some View {
        DemoScreen(demo: .contentInteraction, hint: "Swipe the list: it scrolls instead of growing the sheet") {
            PresentButton("Show Places") { isPresented = true }
        }
        .sheet(isPresented: $isPresented) {
            List(Place.all + Place.all.map { Place(id: $0.id + "2", name: $0.name + " II", category: $0.category,
                                                   distance: $0.distance, rating: $0.rating, symbol: $0.symbol,
                                                   color: $0.color, about: $0.about) }) { place in
                Label {
                    Text(place.name)
                } icon: {
                    PlaceIcon(place: place, size: 30)
                }
            }
            .presentationDetents([.medium, .large])
            .presentationContentInteraction(.scrolls)
        }
    }
}

// MARK: - 17. Stacked sheets

struct StackedSheetsDemo: View {
    @State private var isPresented = DemoCase.autoPresent

    var body: some View {
        DemoScreen(demo: .stacked) {
            PresentButton("Open Level 1", systemImage: "square.stack") { isPresented = true }
        }
        .sheet(isPresented: $isPresented) {
            StackLevel(level: 1)
        }
    }
}

private struct StackLevel: View {
    let level: Int
    @State private var showNext = false
    @Environment(\.dismiss) private var dismiss

    private let colors: [Color] = [.blue, .purple, .pink, .orange]

    var body: some View {
        VStack(spacing: 16) {
            Text("Level \(level)").font(.largeTitle.bold())
            Button("Open Level \(level + 1)") { showNext = true }
                .buttonStyle(.borderedProminent)
                .controlSize(.large)
            Button("Close") { dismiss() }
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(colors[(level - 1) % colors.count].opacity(0.15))
        .sheet(isPresented: $showNext) {
            StackLevel(level: level + 1)
        }
    }
}
