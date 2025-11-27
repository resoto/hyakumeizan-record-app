import Foundation
import SwiftData

struct Mountain: Identifiable, Codable, Hashable {
    var id: Int
    var name: String
    var nameKana: String
    var elevation: Int
    var prefecture: String
    var latitude: Double
    var longitude: Double
    var isClimbed: Bool = false
    var climbedDate: Date? = nil
    
    enum CodingKeys: String, CodingKey {
        case id, name, nameKana, elevation, prefecture, latitude, longitude
        // isClimbed and climbedDate are local user state, handled separately or merged
    }
}
