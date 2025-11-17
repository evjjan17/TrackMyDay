import SwiftUI

struct ContentView: View {
    let events: [Event] = .preview

    var body: some View {
        VStack {
            ForEach(events) { event in
                Text(event.description)
            }
        }
        .padding()
    }
}

#Preview {
    ContentView()
}
