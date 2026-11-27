import SwiftUI

// MARK: - 15. Presentation sizing

struct SizingDemo: View {
    enum Sizing: String, Identifiable, CaseIterable {
        case form, page, fitted
        var id: Self { self }
    }

    @State private var sizing: Sizing? = DemoCase.autoPresent ? .fitted : nil

    var body: some View {
        DemoScreen(demo: .sizing, hint: "Run it on iPad to see the biggest difference") {
            VStack(spacing: 12) {
                ForEach(Sizing.allCases) { option in
                    PresentButton(".\(option.rawValue)", systemImage: "rectangle.center.inset.filled") {
                        sizing = option
                    }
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
