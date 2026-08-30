import Foundation

struct RestaurantPhoto: Codable {

    let id: Int
    let restaurant: Int
    let image: String
    let createdAt: String

    enum CodingKeys: String, CodingKey {
        case id
        case restaurant
        case image
        case createdAt = "created_at"
    }
}
