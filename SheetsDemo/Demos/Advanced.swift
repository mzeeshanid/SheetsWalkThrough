import SwiftUI

// MARK: - 11. Full screen cover vs sheet

struct FullScreenCoverDemo: View {
    @State private var showSheet = false
    @State private var showCover = DemoCase.autoPresent

    var body: some View {
        DemoScreen(demo: .fullScreenCover) {
            VStack(spacing: 12) {
                PresentButton("Sheet", systemImage: "rectangle.bottomhalf.inset.filled") { showSheet = true }
                PresentButton("Full Screen Cover", systemImage: "rectangle.inset.filled") { showCover = true }
            }
        }
        .sheet(isPresented: $showSheet) {
            SheetHeader(title: "Sheet", subtitle: "The screen behind stays visible. Swipe down to dismiss.")
                .padding(24)
                .frame(maxHeight: .infinity, alignment: .top)
        }
        .fullScreenCover(isPresented: $showCover) {
            OnboardingCover()
        }
    }
}

private struct OnboardingCover: View {
    @Environment(\.dismiss) private var dismiss

    var body: some View {
        VStack(spacing: 20) {
            Spacer()
            Image(systemName: "sparkles")
                .font(.system(size: 64))
                .foregroundStyle(.white)
            Text("Welcome!").font(.largeTitle.bold())
            Text("A full screen cover can't be swiped away, so add your own button to close it.")
                .multilineTextAlignment(.center)
                .opacity(0.85)
            Spacer()
            Button { dismiss() } label: {
                Text("Get Started").font(.headline).frame(maxWidth: .infinity).padding(.vertical, 6)
            }
            .buttonStyle(.borderedProminent)
            .tint(.white)
            .foregroundStyle(.indigo)
            .controlSize(.large)
        }
        .foregroundStyle(.white)
        .padding(32)
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(LinearGradient(colors: [.indigo, .blue], startPoint: .top, endPoint: .bottom))
    }
}

// MARK: - 12. Popover on iPhone

struct PopoverDemo: View {
    @State private var showAdaptive = false
    @State private var showPopover = DemoCase.autoPresent

    var body: some View {
        DemoScreen(demo: .popover) {
            VStack(alignment: .leading, spacing: 12) {
                VariantCaption(text: "Default — becomes a sheet on iPhone")
                PresentButton("Default Popover", systemImage: "bubble.middle.top") { showAdaptive = true }
                    .popover(isPresented: $showAdaptive) {
                        SheetHeader(title: "Filters", subtitle: "On iPhone this shows as a sheet.")
                            .padding(24)
                            .frame(maxHeight: .infinity, alignment: .top)
                    }

                VariantCaption(text: ".presentationCompactAdaptation(.popover)")
                    .padding(.top, 8)
                PresentButton("Real Popover", systemImage: "bubble.middle.top.fill") { showPopover = true }
                    .popover(isPresented: $showPopover, arrowEdge: .top) {
                        FilterOptions()
                            .presentationCompactAdaptation(.popover)
                    }
            }
        }
    }
}

private struct FilterOptions: View {
    @State private var openNow = true
    @State private var topRated = false

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            Toggle("Open now", isOn: $openNow)
            Toggle("Top rated", isOn: $topRated)
        }
        .padding()
        .frame(width: 240)
    }
}

// MARK: - 13. Inspector

struct InspectorDemo: View {
    @State private var showInspector = DemoCase.autoPresent
    @State private var place: Place = .cafe

    var body: some View {
        DemoScreen(demo: .inspector, hint: "Tap the info button in the toolbar") {
            PlaceDetail(place: place)
                .padding()
                .background(Color(.secondarySystemGroupedBackground), in: .rect(cornerRadius: 16))
        }
        .toolbar {
            Button("Inspector", systemImage: "info.circle") { showInspector.toggle() }
        }
        .inspector(isPresented: $showInspector) {
            Form {
                Section("Details") {
                    LabeledContent("Category", value: place.category)
                    LabeledContent("Distance", value: place.distance)
                    LabeledContent("Rating", value: String(format: "%.1f ★", place.rating))
                }
                Section("Show") {
                    Picker("Place", selection: $place) {
                        ForEach(Place.all) { Text($0.name).tag($0) }
                    }
                }
            }
            .inspectorColumnWidth(min: 240, ideal: 300, max: 360)
            .presentationDetents([.medium, .large])
        }
    }
}

// MARK: - 14. Zoom transition

struct ZoomTransitionDemo: View {
    @Namespace private var namespace
    @State private var selectedPlace: Place? = DemoCase.autoPresent ? .cafe : nil

    var body: some View {
        DemoScreen(demo: .zoom, hint: "Tap a place to zoom into its sheet") {
            LazyVGrid(columns: [GridItem(.adaptive(minimum: 150), spacing: 12)], spacing: 12) {
                ForEach(Place.all) { place in
                    Button { selectedPlace = place } label: {
                        VStack(spacing: 10) {
                            PlaceIcon(place: place, size: 56)
                            Text(place.name).font(.subheadline.weight(.semibold)).lineLimit(1)
                        }
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 20)
                        .background(Color(.secondarySystemGroupedBackground), in: .rect(cornerRadius: 16))
                    }
                    .buttonStyle(.plain)
                    .matchedTransitionSource(id: place.id, in: namespace)
                }
            }
        }
        .sheet(item: $selectedPlace) { place in
            PlaceDetail(place: place)
                .padding(24)
                .frame(maxHeight: .infinity, alignment: .top)
                .navigationTransition(.zoom(sourceID: place.id, in: namespace))
        }
    }
}
