import SwiftUI

/// A tiny model used by every demo so the sheets have something realistic to show.
struct Place: Identifiable, Hashable {
    let id: String
    var name: String
    var category: String
    var distance: String
    var rating: Double
    var symbol: String
    var color: Color
    var about: String

    static let cafe = Place(
        id: "cafe", name: "Harbor Coffee", category: "Café", distance: "0.4 km",
        rating: 4.7, symbol: "cup.and.saucer.fill", color: .brown,
        about: "Small-batch roasts, window seats over the marina and fresh pastries every morning."
    )

    static let all: [Place] = [
        .cafe,
        Place(id: "park", name: "Riverside Park", category: "Park", distance: "1.2 km",
              rating: 4.8, symbol: "tree.fill", color: .green,
              about: "Walking trails along the river, a playground and open lawns for picnics."),
        Place(id: "museum", name: "City Art Museum", category: "Museum", distance: "2.5 km",
              rating: 4.6, symbol: "building.columns.fill", color: .purple,
              about: "Modern and classic collections across three floors, with a rooftop terrace."),
        Place(id: "market", name: "Old Town Market", category: "Market", distance: "0.9 km",
              rating: 4.5, symbol: "basket.fill", color: .orange,
              about: "Local produce, street food stalls and handmade goods, open every weekend."),
        Place(id: "beach", name: "North Beach", category: "Beach", distance: "4.1 km",
              rating: 4.9, symbol: "beach.umbrella.fill", color: .cyan,
              about: "A long sandy beach with lifeguards, showers and a boardwalk."),
        Place(id: "gym", name: "Summit Climbing", category: "Gym", distance: "3.3 km",
              rating: 4.4, symbol: "figure.climbing", color: .red,
              about: "Bouldering and top-rope walls for every level, plus a small café."),
    ]
}
