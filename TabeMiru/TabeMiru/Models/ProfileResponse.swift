//
//  ProfileResponse.swift
//  TabeMiru
//
//  Created by Abboskhon Rakhimov on 20/08/26.
//

import Foundation

struct ProfileResponse: Decodable {

    let id: Int
    let username: String
    let email: String

    let firstName: String
    let lastName: String

    let avatarURL: String?

    enum CodingKeys: String, CodingKey {

        case id
        case username
        case email

        // JSONDecoder .convertFromSnakeCase
        // converts first_name -> firstName
        case firstName
        case lastName

        // avatar_url -> avatarUrl
        case avatarURL = "avatarUrl"
    }
}
