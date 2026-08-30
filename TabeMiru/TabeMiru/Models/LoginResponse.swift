import Foundation

struct LoginResponse: Decodable {
    
    let token: String
    let userID: Int
    let username: String
    let name: String
    let email: String

    enum CodingKeys: String, CodingKey {
        case token
        case userID = "user_id"
        case username
        case name
        case email
    }
}


