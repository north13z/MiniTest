import SwiftUI

@main
struct MiniTestApp: App {
    var body: some Scene {
        WindowGroup { ContentView() }
    }
}

struct ContentView: View {
    @AppStorage("compteur") private var compteur = 0

    var body: some View {
        VStack(spacing: 30) {
            Text("Ma première appli")
                .font(.title.bold())
            Text("\(compteur)")
                .font(.system(size: 90, weight: .bold, design: .rounded))
            Button("+1") { compteur += 1 }
                .font(.title)
                .buttonStyle(.borderedProminent)
            Button("Remettre à zéro", role: .destructive) { compteur = 0 }
        }
        .padding()
    }
}
