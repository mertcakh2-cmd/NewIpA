#if canImport(AppCore)
import AppCore
#endif
import SwiftUI

@main
struct MyApp: App {
    var body: some Scene {
        WindowGroup { ContentView() }
    }
}

struct ContentView: View {
    @State private var counter = Counter()

    var body: some View {
        VStack(spacing: 24) {
            Text("\(counter.value)").font(.system(size: 72, weight: .bold))
            HStack(spacing: 24) {
                Button("-") { counter.decrement() }
                Button("+") { counter.increment() }
            }
            .font(.largeTitle)
            .buttonStyle(.borderedProminent)
        }
    }
}
