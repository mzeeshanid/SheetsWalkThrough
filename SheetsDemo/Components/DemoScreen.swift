import SwiftUI

/// Shared chrome for every demo: a short explanation, the interactive content and a hint.
struct DemoScreen<Content: View>: View {
    let demo: DemoCase
    var hint = "Tap a button to present the sheet"
    @ViewBuilder var content: Content

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 20) {
                Text(demo.summary)
                    .font(.subheadline)
                    .foregroundStyle(.secondary)

                content

                Label(hint, systemImage: "hand.tap")
                    .font(.footnote)
                    .foregroundStyle(.secondary)
            }
            .padding()
        }
        .background(Color(.systemGroupedBackground))
        .navigationTitle(demo.title)
        .navigationBarTitleDisplayMode(.inline)
    }
}

/// A caption shown above a control when a screen contains more than one variation.
struct VariantCaption: View {
    let text: String
    var body: some View {
        Text(text.uppercased())
            .font(.caption.weight(.semibold))
            .foregroundStyle(.secondary)
    }
}

/// The large, full-width button every demo uses to present its sheet.
struct PresentButton: View {
    let title: String
    var systemImage = "rectangle.bottomhalf.inset.filled"
    let action: () -> Void

    init(_ title: String, systemImage: String = "rectangle.bottomhalf.inset.filled", action: @escaping () -> Void) {
        self.title = title
        self.systemImage = systemImage
        self.action = action
    }

    var body: some View {
        Button(action: action) {
            Label(title, systemImage: systemImage)
                .font(.headline)
                .frame(maxWidth: .infinity)
                .padding(.vertical, 6)
        }
        .buttonStyle(.borderedProminent)
        .buttonBorderShape(.roundedRectangle(radius: 14))
        .controlSize(.large)
    }
}
