import SwiftUI

struct MountainListView: View {
    @EnvironmentObject var store: MountainStore
    @State private var showClimbedOnly = false
    
    var filteredMountains: [Mountain] {
        store.mountains.filter { mountain in
            (!showClimbedOnly || mountain.isClimbed)
        }
    }
    
    var body: some View {
        NavigationView {
            List(filteredMountains) { mountain in
                NavigationLink(destination: MountainDetailView(mountain: mountain)) {
                    HStack {
                        VStack(alignment: .leading) {
                            Text(mountain.name)
                                .font(.headline)
                            Text("\(mountain.elevation)m - \(mountain.prefecture)")
                                .font(.subheadline)
                                .foregroundColor(.secondary)
                        }
                        Spacer()
                        if mountain.isClimbed {
                            Image(systemName: "checkmark.seal.fill")
                                .foregroundColor(.green)
                        }
                    }
                }
            }
            .navigationTitle("日本百名山")
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Toggle("Climbed Only", isOn: $showClimbedOnly)
                        .toggleStyle(SwitchToggleStyle(tint: .green))
                        .labelsHidden()
                }
            }
        }
    }
}
