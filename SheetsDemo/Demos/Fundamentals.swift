import SwiftUI

// MARK: - 1. Basic sheet

struct BasicSheetDemo: View {
    @State private var isPresented = DemoCase.autoPresent

    var body: some View {
        DemoScreen(demo: .basic) {
            PresentButton("Show Sheet") { isPresented = true }
        }
        .sheet(isPresented: $isPresented) {
            VStack(spacing: 16) {
                Image(systemName: "hand.wave.fill")
                    .font(.system(size: 56))
                    .foregroundStyle(.tint)
                Text("Hello from a sheet!").font(.title.bold())
                Text("Swipe down to dismiss.").foregroundStyle(.secondary)
            }
        }
    }
}

// MARK: - 2. Item-driven sheet

struct ItemSheetDemo: View {
    @State private var selectedPlace: Place? = DemoCase.autoPresent ? .cafe : nil

    var body: some View {
        DemoScreen(demo: .item, hint: "Tap a place to open its sheet") {
            VStack(spacing: 12) {
                ForEach(Place.all.prefix(4)) { place in
                    Button { selectedPlace = place } label: {
                        PlaceCard(place: place)
                    }
                    .buttonStyle(.plain)
                }
            }
        }
        .sheet(item: $selectedPlace) { place in
            PlaceDetail(place: place)
                .padding(24)
                .frame(maxHeight: .infinity, alignment: .top)
                .presentationDetents([.medium])
        }
    }
}

// MARK: - 3. Dismiss from inside

struct DismissSheetDemo: View {
    @State private var isPresented = DemoCase.autoPresent

    var body: some View {
        DemoScreen(demo: .dismiss) {
            PresentButton("Edit Profile", systemImage: "person.crop.circle") { isPresented = true }
        }
        .sheet(isPresented: $isPresented) {
            EditProfileSheet()
        }
    }
}

private struct EditProfileSheet: View {
    @Environment(\.dismiss) private var dismiss
    @State private var name = "Taylor Morgan"
    @State private var notifications = true

    var body: some View {
        NavigationStack {
            Form {
                TextField("Name", text: $name)
                Toggle("Notifications", isOn: $notifications)
            }
            .navigationTitle("Edit Profile")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Cancel") { dismiss() }
                }
                ToolbarItem(placement: .confirmationAction) {
                    Button("Done") { dismiss() }
                }
            }
        }
    }
}
