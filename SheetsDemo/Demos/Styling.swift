import SwiftUI

// MARK: - 7. Presentation background

struct BackgroundDemo: View {
    enum Style: String, Identifiable {
        case material, color, gradient
        var id: Self { self }
    }

    @State private var style: Style? = DemoCase.autoPresent ? .gradient : nil

    var body: some View {
        DemoScreen(demo: .background) {
            VStack(spacing: 12) {
                PresentButton("Material", systemImage: "square.on.square.intersection.dashed") { style = .material }
                PresentButton("Color", systemImage: "paintpalette") { style = .color }
                PresentButton("Gradient", systemImage: "circle.lefthalf.filled") { style = .gradient }
            }
        }
        .sheet(item: $style) { style in
            let content = SheetHeader(title: style.rawValue.capitalized, subtitle: "presentationBackground")
                .padding(24)
                .frame(maxHeight: .infinity, alignment: .top)
                .presentationDetents([.medium])

            switch style {
            case .material:
                content.presentationBackground(.ultraThinMaterial)
            case .color:
                content.presentationBackground(.mint)
            case .gradient:
                content
                    .foregroundStyle(.white)
                    .presentationBackground {
                        LinearGradient(colors: [.indigo, .purple, .pink],
                                       startPoint: .topLeading, endPoint: .bottomTrailing)
                    }
            }
        }
    }
}

// MARK: - 8. Corner radius

struct CornerRadiusDemo: View {
    @State private var isPresented = DemoCase.autoPresent
    @State private var radius: CGFloat = 48

    var body: some View {
        DemoScreen(demo: .cornerRadius) {
            VStack(alignment: .leading, spacing: 12) {
                VariantCaption(text: "Radius: \(Int(radius)) pt")
                Slider(value: $radius, in: 0...60, step: 4)
                PresentButton("Show Sheet") { isPresented = true }
            }
        }
        .sheet(isPresented: $isPresented) {
            VStack(alignment: .leading, spacing: 16) {
                SheetHeader(title: "\(Int(radius)) pt corners")
                Slider(value: $radius, in: 0...60, step: 4)
            }
            .padding(24)
            .padding(.top, 12)
            .frame(maxHeight: .infinity, alignment: .top)
            .presentationDetents([.medium])
            .presentationCornerRadius(radius)
        }
    }
}

// MARK: - 9. Background interaction (Maps style)

struct BackgroundInteractionDemo: View {
    @State private var isPresented = true
    @State private var detent: PresentationDetent = .height(150)
    @State private var selected: Place = .cafe

    var body: some View {
        ZStack {
            FakeMap(selected: $selected)
                .ignoresSafeArea()
        }
        .navigationTitle(DemoCase.backgroundInteraction.title)
        .navigationBarTitleDisplayMode(.inline)
        .sheet(isPresented: $isPresented) {
            ScrollView {
                PlaceDetail(place: selected)
                    .padding(24)
            }
            .scrollBounceBehavior(.basedOnSize)
            .presentationDetents([.height(150), .medium, .large], selection: $detent)
            .presentationBackgroundInteraction(.enabled(upThrough: .medium))
            .interactiveDismissDisabled()
        }
        .onDisappear { isPresented = false }
    }
}

/// A stand-in for a map: tap a pin and the sheet behind it updates.
private struct FakeMap: View {
    @Binding var selected: Place

    private let positions: [CGPoint] = [
        CGPoint(x: 0.3, y: 0.25), CGPoint(x: 0.7, y: 0.18), CGPoint(x: 0.55, y: 0.4),
        CGPoint(x: 0.2, y: 0.5), CGPoint(x: 0.8, y: 0.55), CGPoint(x: 0.45, y: 0.62),
    ]

    var body: some View {
        GeometryReader { proxy in
            ZStack {
                LinearGradient(colors: [Color.green.opacity(0.25), Color.teal.opacity(0.25)],
                               startPoint: .top, endPoint: .bottom)
                // A few "roads".
                Path { path in
                    path.move(to: CGPoint(x: 0, y: proxy.size.height * 0.33))
                    path.addLine(to: CGPoint(x: proxy.size.width, y: proxy.size.height * 0.45))
                    path.move(to: CGPoint(x: proxy.size.width * 0.4, y: 0))
                    path.addLine(to: CGPoint(x: proxy.size.width * 0.6, y: proxy.size.height))
                }
                .stroke(Color(.systemBackground), lineWidth: 14)

                ForEach(Array(Place.all.enumerated()), id: \.element.id) { index, place in
                    Button { withAnimation { selected = place } } label: {
                        PlaceIcon(place: place, size: selected == place ? 48 : 36)
                            .shadow(radius: 4, y: 2)
                    }
                    .position(x: proxy.size.width * positions[index].x,
                              y: proxy.size.height * positions[index].y)
                }
            }
        }
    }
}

// MARK: - 10. Prevent swipe to dismiss

struct InteractiveDismissDemo: View {
    @State private var isPresented = DemoCase.autoPresent

    var body: some View {
        DemoScreen(demo: .interactiveDismiss) {
            PresentButton("New Note", systemImage: "square.and.pencil") { isPresented = true }
        }
        .sheet(isPresented: $isPresented) {
            NewNoteSheet()
        }
    }
}

private struct NewNoteSheet: View {
    @Environment(\.dismiss) private var dismiss
    @State private var text = ""
    @State private var showDiscardDialog = false
    @FocusState private var isEditing: Bool

    private var hasChanges: Bool { !text.isEmpty }

    var body: some View {
        NavigationStack {
            Form {
                TextField("Start typing…", text: $text, axis: .vertical)
                    .lineLimit(5...)
                    .focused($isEditing)
            }
            .navigationTitle("New Note")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Cancel") {
                        isEditing = false
                        if hasChanges { showDiscardDialog = true } else { dismiss() }
                    }
                    .confirmationDialog("Discard this note?", isPresented: $showDiscardDialog,
                                        titleVisibility: .visible) {
                        Button("Discard Changes", role: .destructive) { dismiss() }
                        Button("Keep Editing", role: .cancel) { }
                    }
                }
                ToolbarItem(placement: .confirmationAction) {
                    Button("Save") { dismiss() }.disabled(!hasChanges)
                }
            }
        }
        .interactiveDismissDisabled(hasChanges)
    }
}
