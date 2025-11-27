import SwiftUI

struct StatsView: View {
    @EnvironmentObject var store: MountainStore
    
    var climbedCount: Int {
        store.mountains.filter { $0.isClimbed }.count
    }
    
    var progress: Double {
        Double(climbedCount) / Double(store.mountains.count)
    }
    
    var body: some View {
        NavigationView {
            VStack(spacing: 40) {
                Text("達成状況")
                    .font(.largeTitle)
                    .fontWeight(.bold)
                
                ZStack {
                    Circle()
                        .stroke(lineWidth: 20.0)
                        .opacity(0.3)
                        .foregroundColor(Color.green)
                    
                    Circle()
                        .trim(from: 0.0, to: CGFloat(min(self.progress, 1.0)))
                        .stroke(style: StrokeStyle(lineWidth: 20.0, lineCap: .round, lineJoin: .round))
                        .foregroundColor(Color.green)
                        .rotationEffect(Angle(degrees: 270.0))
                        .animation(.linear, value: progress)
                    
                    VStack {
                        Text("\(climbedCount) / \(store.mountains.count)")
                            .font(.title)
                            .fontWeight(.bold)
                        Text("座")
                            .font(.caption)
                    }
                }
                .frame(width: 200, height: 200)
                .padding()
                
                if climbedCount == store.mountains.count && store.mountains.count > 0 {
                    Text("百名山制覇おめでとうございます！")
                        .font(.headline)
                        .foregroundColor(.orange)
                } else {
                    Text("残りの山も楽しみましょう！")
                        .font(.subheadline)
                        .foregroundColor(.secondary)
                }
                
                Spacer()
            }
            .navigationTitle("ステータス")
        }
    }
}
