import Foundation
import Combine

class MountainStore: ObservableObject {
    @Published var mountains: [Mountain] = []
    
    private let saveKey = "SavedMountains"
    
    init() {
        loadMountains()
    }
    
    func loadMountains() {
        // 1. Load static data
        guard let url = Bundle.main.url(forResource: "mountains", withExtension: "json") else {
            // Fallback for preview/testing if bundle resource not found (e.g. running in swift script)
            // In a real app, this file must exist.
            print("Static mountains.json not found")
            return
        }
        
        do {
            let data = try Data(contentsOf: url)
            var loadedMountains = try JSONDecoder().decode([Mountain].self, from: data)
            
            // 2. Load user progress
            let userProgress = loadUserProgress()
            
            // 3. Merge
            for i in 0..<loadedMountains.count {
                let id = loadedMountains[i].id
                if let progress = userProgress[id] {
                    loadedMountains[i].isClimbed = progress.isClimbed
                    loadedMountains[i].climbedDate = progress.climbedDate
                }
            }
            
            self.mountains = loadedMountains
        } catch {
            print("Failed to load mountains: \(error)")
        }
    }
    
    // Simple struct to save user progress
    struct UserProgress: Codable {
        let id: Int
        let isClimbed: Bool
        let climbedDate: Date?
    }
    
    private func loadUserProgress() -> [Int: UserProgress] {
        let fileURL = getDocumentsDirectory().appendingPathComponent("user_progress.json")
        do {
            let data = try Data(contentsOf: fileURL)
            let progressList = try JSONDecoder().decode([UserProgress].self, from: data)
            var dict: [Int: UserProgress] = [:]
            for p in progressList {
                dict[p.id] = p
            }
            return dict
        } catch {
            return [:]
        }
    }
    
    func toggleClimbed(mountain: Mountain) {
        if let index = mountains.firstIndex(where: { $0.id == mountain.id }) {
            mountains[index].isClimbed.toggle()
            if mountains[index].isClimbed {
                mountains[index].climbedDate = Date()
            } else {
                mountains[index].climbedDate = nil
            }
            saveUserProgress()
        }
    }
    
    func updateDate(mountain: Mountain, date: Date) {
        if let index = mountains.firstIndex(where: { $0.id == mountain.id }) {
            mountains[index].climbedDate = date
            // Ensure it's marked as climbed if a date is set
            if !mountains[index].isClimbed {
                mountains[index].isClimbed = true
            }
            saveUserProgress()
        }
    }
    
    private func saveUserProgress() {
        let progressList = mountains.filter { $0.isClimbed }.map {
            UserProgress(id: $0.id, isClimbed: $0.isClimbed, climbedDate: $0.climbedDate)
        }
        
        let fileURL = getDocumentsDirectory().appendingPathComponent("user_progress.json")
        do {
            let data = try JSONEncoder().encode(progressList)
            try data.write(to: fileURL)
        } catch {
            print("Failed to save user progress: \(error)")
        }
    }
    
    private func getDocumentsDirectory() -> URL {
        FileManager.default.urls(for: .documentDirectory, in: .userDomainMask)[0]
    }
}
