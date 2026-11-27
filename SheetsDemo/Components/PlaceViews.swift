import SwiftUI

struct PlaceIcon: View {
    let place: Place
    var size: CGFloat = 44

    var body: some View {
        Image(systemName: place.symbol)
            .font(.system(size: size * 0.48))
            .foregroundStyle(.white)
            .frame(width: size, height: size)
            .background(place.color.gradient, in: .rect(cornerRadius: size * 0.24))
    }
}

/// A tappable card used as the source of item-driven and zoom sheets.
struct PlaceCard: View {
    let place: Place

    var body: some View {
        HStack(spacing: 14) {
            PlaceIcon(place: place, size: 52)
            VStack(alignment: .leading, spacing: 4) {
                Text(place.name).font(.headline)
                Text("\(place.category) · \(place.distance)")
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
            }
            Spacer()
            Image(systemName: "chevron.right")
                .font(.footnote.weight(.semibold))
                .foregroundStyle(.tertiary)
        }
        .padding()
        .background(Color(.secondarySystemGroupedBackground), in: .rect(cornerRadius: 16))
        .contentShape(.rect(cornerRadius: 16))
    }
}

/// The content shown inside most sheets.
struct PlaceDetail: View {
    let place: Place

    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            HStack(spacing: 14) {
                PlaceIcon(place: place, size: 60)
                VStack(alignment: .leading, spacing: 4) {
                    Text(place.name).font(.title2.bold())
                    Text("\(place.category) · \(place.distance)")
                        .foregroundStyle(.secondary)
                }
            }

            HStack(spacing: 10) {
                InfoPill(systemImage: "star.fill", text: String(format: "%.1f", place.rating), tint: .yellow)
                InfoPill(systemImage: "clock", text: "Open now", tint: .green)
                InfoPill(systemImage: "figure.walk", text: place.distance, tint: .blue)
            }

            Text(place.about)
                .font(.body)
                .foregroundStyle(.secondary)

            HStack(spacing: 12) {
                Button("Directions", systemImage: "arrow.triangle.turn.up.right.diamond.fill") { }
                    .buttonStyle(.borderedProminent)
                Button("Call", systemImage: "phone.fill") { }
                    .buttonStyle(.bordered)
            }
            .controlSize(.large)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
    }
}

struct InfoPill: View {
    let systemImage: String
    let text: String
    var tint: Color = .accentColor

    var body: some View {
        Label(text, systemImage: systemImage)
            .font(.caption.weight(.semibold))
            .labelStyle(PillLabelStyle(tint: tint))
            .padding(.horizontal, 10)
            .padding(.vertical, 6)
            .background(.quaternary.opacity(0.6), in: .capsule)
    }
}

private struct PillLabelStyle: LabelStyle {
    let tint: Color
    func makeBody(configuration: Configuration) -> some View {
        HStack(spacing: 4) {
            configuration.icon.foregroundStyle(tint)
            configuration.title
        }
    }
}

/// A small header used at the top of sheets that show their current size.
struct SheetHeader: View {
    let title: String
    var subtitle: String? = nil

    var body: some View {
        VStack(alignment: .leading, spacing: 4) {
            Text(title).font(.title2.bold())
            if let subtitle {
                Text(subtitle).font(.subheadline).foregroundStyle(.secondary)
            }
        }
        .frame(maxWidth: .infinity, alignment: .leading)
    }
}
