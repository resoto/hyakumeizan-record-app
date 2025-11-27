import SwiftUI

struct MountainDetailView: View {
    @EnvironmentObject var store: MountainStore
    var mountain: Mountain
    
    // We use a local state to bind to the date picker, and update the store on change
    @State private var climbDate: Date = Date()
    
    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 20) {
                // Header Image Placeholder
                Rectangle()
                    .fill(Color.gray.opacity(0.3))
                    .frame(height: 200)
                    .overlay(
                        Text(mountain.name)
                            .font(.largeTitle)
                            .fontWeight(.bold)
                            .foregroundColor(.primary)
                    )
                
                VStack(alignment: .leading, spacing: 10) {
                    HStack {
                        Text("標高:")
                        Spacer()
                        Text("\(mountain.elevation)m")
                    }
                    Divider()
                    HStack {
                        Text("都道府県:")
                        Spacer()
                        Text(mountain.prefecture)
                    }
                    Divider()
                    HStack {
                        Text("読み:")
                        Spacer()
                        Text(mountain.nameKana)
                    }
                }
                .padding()
                .background(Color(UIColor.secondarySystemBackground))
                .cornerRadius(10)
                .padding(.horizontal)
                
                // Climbed Status
                VStack {
                    Toggle(isOn: Binding(
                        get: { mountain.isClimbed },
                        set: { _ in store.toggleClimbed(mountain: mountain) }
                    )) {
                        Text("登頂済み")
                            .font(.headline)
                    }
                    .padding()
                    
                    if mountain.isClimbed {
                        DatePicker("登頂日", selection: Binding(
                            get: { mountain.climbedDate ?? Date() },
                            set: { newDate in store.updateDate(mountain: mountain, date: newDate) }
                        ), displayedComponents: .date)
                        .padding(.horizontal)
                    }
                }
                .padding()
                .background(Color(UIColor.secondarySystemBackground))
                .cornerRadius(10)
                .padding(.horizontal)
                
                Spacer()
            }
        }
        .navigationTitle(mountain.name)
        .navigationBarTitleDisplayMode(.inline)
    }
}
