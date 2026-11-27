import SwiftUI

struct ContentView: View {
    @State private var path: [DemoCase] = DemoCase.fromLaunchArguments.map { [$0] } ?? []

    var body: some View {
        NavigationStack(path: $path) {
            List {
                ForEach(DemoCase.groups, id: \.0) { group in
                    Section(group.0) {
                        ForEach(group.1) { demo in
                            NavigationLink(value: demo) {
                                Label {
                                    VStack(alignment: .leading, spacing: 2) {
                                        Text(demo.title)
                                        Text(demo.minimumOS)
                                            .font(.caption)
                                            .foregroundStyle(.secondary)
                                    }
                                } icon: {
                                    Image(systemName: demo.symbol)
                                        .foregroundStyle(.tint)
                                }
                            }
                        }
                    }
                }
            }
            .navigationTitle("Sheets")
            .navigationDestination(for: DemoCase.self) { demo in
                DemoDetailView(demo: demo)
            }
        }
    }
}

#Preview {
    ContentView()
}
