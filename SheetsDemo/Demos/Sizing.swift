import SwiftUI

// MARK: - 4. Medium & large detents

struct DetentsDemo: View {
    @State private var isPresented = DemoCase.autoPresent

    var body: some View {
        DemoScreen(demo: .detents, hint: "Drag the sheet up to expand it") {
            PresentButton("Show Half Sheet") { isPresented = true }
        }
        .sheet(isPresented: $isPresented) {
            ScrollView {
                PlaceDetail(place: .cafe)
                    .padding(24)
            }
            .presentationDetents([.medium, .large])
        }
    }
}

// MARK: - 5. Custom heights

struct CustomHeightsDemo: View {
    enum Size: String, Identifiable {
        case fixed, fraction, mixed
        var id: Self { self }
    }

    @State private var size: Size? = DemoCase.autoPresent ? .fixed : nil

    var body: some View {
        DemoScreen(demo: .customHeights) {
            VStack(spacing: 12) {
                PresentButton(".height(200)", systemImage: "ruler") { size = .fixed }
                PresentButton(".fraction(0.3)", systemImage: "percent") { size = .fraction }
                PresentButton("200 pt, 50%, large", systemImage: "square.3.layers.3d") { size = .mixed }
            }
        }
        .sheet(item: $size) { size in
            switch size {
            case .fixed:
                SheetHeader(title: "Fixed height", subtitle: "Always 200 points tall.")
                    .padding(24)
                    .presentationDetents([.height(200)])
            case .fraction:
                SheetHeader(title: "Fraction", subtitle: "30% of the available height.")
                    .padding(24)
                    .presentationDetents([.fraction(0.3)])
            case .mixed:
                SheetHeader(title: "Mixed detents", subtitle: "Drag between 200 pt, half and full height.")
                    .padding(24)
                    .frame(maxHeight: .infinity, alignment: .top)
                    .presentationDetents([.height(200), .fraction(0.5), .large])
            }
        }
    }
}

// MARK: - 6. Selected detent & drag indicator

struct SelectedDetentDemo: View {
    @State private var isPresented = DemoCase.autoPresent
    @State private var detent: PresentationDetent = .medium

    var body: some View {
        DemoScreen(demo: .selectedDetent) {
            PresentButton("Show Sheet") { isPresented = true }
        }
        .sheet(isPresented: $isPresented) {
            VStack(alignment: .leading, spacing: 20) {
                SheetHeader(title: "Now Playing", subtitle: "Current detent: \(detent.label)")

                Picker("Detent", selection: $detent.animation()) {
                    Text("Small").tag(PresentationDetent.height(160))
                    Text("Medium").tag(PresentationDetent.medium)
                    Text("Large").tag(PresentationDetent.large)
                }
                .pickerStyle(.segmented)
            }
            .padding(24)
            .padding(.top, 8)
            .frame(maxHeight: .infinity, alignment: .top)
            .presentationDetents([.height(160), .medium, .large], selection: $detent)
            .presentationDragIndicator(.visible)
        }
    }
}

extension PresentationDetent {
    var label: String {
        switch self {
        case .medium: "Medium"
        case .large: "Large"
        default: "Small"
        }
    }
}
