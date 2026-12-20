import SwiftUI

struct ContentView: View {
    @State private var items = ["First item", "Second item", "Third item"]

    var body: some View {
        NavigationStack {
            List {
                ForEach(items, id: \.self) { item in
                    Text(item)
                }
                .onDelete { items.remove(atOffsets: $0) }
            }
            .navigationTitle("SeedApp")
            .toolbar {
                Button("Add", systemImage: "plus") {
                    items.append("Item \(items.count + 1)")
                }
            }
        }
    }
}

#Preview {
    ContentView()
}
