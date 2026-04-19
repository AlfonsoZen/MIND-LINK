import SwiftUI

struct ContentView: View {
    var body: some View {
        TabView {
            HomeView()
                .tabItem {
                    Label("Home", systemImage: "house.fill")
                }
            
            JournalView()
                .tabItem {
                    Label("Journal", systemImage: "text.badge.plus")
                }
            
            AppointmentsView()
                .tabItem {
                    Label("Citas", systemImage: "calendar")
                }
            
            Text("Perfil View")
                .tabItem {
                    Label("Perfil", systemImage: "person.fill")
                }
        }
        // Tint color para el ícono seleccionado
        .accentColor(.black) 
    }
}

#Preview {
    ContentView()
}