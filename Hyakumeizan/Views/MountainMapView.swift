import SwiftUI
import MapKit

struct MountainMapView: View {
    @EnvironmentObject var store: MountainStore
    
    // Initial region centered on Japan
    @State private var region = MKCoordinateRegion(
        center: CLLocationCoordinate2D(latitude: 36.2048, longitude: 138.2529),
        span: MKCoordinateSpan(latitudeDelta: 10.0, longitudeDelta: 10.0)
    )
    
    var body: some View {
        NavigationView {
            Map(coordinateRegion: $region, annotationItems: store.mountains) { mountain in
                MapAnnotation(coordinate: CLLocationCoordinate2D(latitude: mountain.latitude, longitude: mountain.longitude)) {
                    NavigationLink(destination: MountainDetailView(mountain: mountain)) {
                        VStack(spacing: 0) {
                            Image(systemName: "mountain.2.fill")
                                .foregroundColor(mountain.isClimbed ? .green : .red)
                                .font(.title)
                            
                            Text(mountain.name)
                                .font(.caption)
                                .fontWeight(.bold)
                                .foregroundColor(.primary)
                                .padding(4)
                                .background(Color(UIColor.systemBackground).opacity(0.8))
                                .cornerRadius(4)
                        }
                    }
                }
            }
            .navigationTitle("百名山マップ")
            .ignoresSafeArea(edges: .bottom)
        }
    }
}

struct MountainMapView_Previews: PreviewProvider {
    static var previews: some View {
        MountainMapView()
            .environmentObject(MountainStore())
    }
}
