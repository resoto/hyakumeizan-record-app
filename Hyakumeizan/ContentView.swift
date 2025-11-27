import SwiftUI

struct ContentView: View {
    var body: some View {
        TabView {
            MountainListView()
                .tabItem {
                    Label("Mountains", systemImage: "list.bullet")
                }
            
            MountainMapView()
                .tabItem {
                    Label("Map", systemImage: "map")
                }
            
            StatsView()
                .tabItem {
                    Label("Stats", systemImage: "chart.bar")
                }
        }
    }
}
