//
//  Review.swift
//  TabeMiru
//
//  Created by Abboskhon Rakhimov on 18/08/26.
//

import UIKit

struct ReviewDraft {
    let restaurant: Restaurant
    var rating: Int = 0
    var text: String = ""
    var photos: [UIImage] = []
}


struct Review: Decodable {
    let id: Int
    let user: Int
    let restaurant: Int
    let username: String
    let rating: Int
    let text: String
    let createdAt: String
    let updatedAt: String
}

struct ReviewPhoto: Decodable {
    let id: Int
    let review: Int
    let image: String
    let createdAt: String
}
