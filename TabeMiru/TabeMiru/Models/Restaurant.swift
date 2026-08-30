//
//  Restaurant.swift
//  TabeMiru
//
//  Created by Abboskhon Rakhimov on 17/08/26.
//

import Foundation

struct Restaurant: Codable {

    let id: Int
    let name: String
    let image: String
    let category: String
    let price: String
    let rating: String
    let address: String
    let latitude: Double
    let longitude: Double
    let phone: String
    let website: String
    let openingTime: String?
    let closingTime: String?
    let description: String
    let isFeatured: Bool
    let isPopular: Bool
    let reviewCount: Int

    // MARK: - Coding Keys

    enum CodingKeys: String, CodingKey {

        case id
        case name
        case image
        case category
        case price
        case rating
        case address
        case latitude
        case longitude
        case phone
        case website
        case openingTime
        case closingTime
        case description
        case isFeatured
        case isPopular
        case reviewCount
    }

    // MARK: - Decoder

    init(
        from decoder: Decoder
    ) throws {

        let container =
            try decoder.container(
                keyedBy: CodingKeys.self
            )

        id =
            try container.decode(
                Int.self,
                forKey: .id
            )

        name =
            try container.decode(
                String.self,
                forKey: .name
            )

        // Backend can return null
        image =
            try container.decodeIfPresent(
                String.self,
                forKey: .image
            ) ?? ""

        category =
            try container.decode(
                String.self,
                forKey: .category
            )

        price =
            try container.decode(
                String.self,
                forKey: .price
            )

        // Backend returns Decimal/number,
        // while UI uses String.
        if let stringRating =
            try? container.decode(
                String.self,
                forKey: .rating
            ) {

            rating =
                stringRating

        } else {

            let numericRating =
                try container.decode(
                    Double.self,
                    forKey: .rating
                )

            rating =
                String(
                    format:
                        "%.1f",
                    numericRating
                )
        }

        address =
            try container.decode(
                String.self,
                forKey: .address
            )

        latitude =
            try container.decode(
                Double.self,
                forKey: .latitude
            )

        longitude =
            try container.decode(
                Double.self,
                forKey: .longitude
            )

        phone =
            try container.decode(
                String.self,
                forKey: .phone
            )

        website =
            try container.decode(
                String.self,
                forKey: .website
            )

        openingTime =
            try container.decodeIfPresent(
                String.self,
                forKey: .openingTime
            )

        closingTime =
            try container.decodeIfPresent(
                String.self,
                forKey: .closingTime
            )

        description =
            try container.decode(
                String.self,
                forKey: .description
            )

        isFeatured =
            try container.decode(
                Bool.self,
                forKey: .isFeatured
            )

        isPopular =
            try container.decode(
                Bool.self,
                forKey: .isPopular
            )

        reviewCount =
            try container.decode(
                Int.self,
                forKey: .reviewCount
            )
    }

    // MARK: - Rating

    var ratingValue: Double {

        max(
            3.0,
            Double(rating) ?? 3.0
        )
    }

    // MARK: - Image URL

    var imageURL: URL? {

        guard !image.isEmpty else {
            return nil
        }

        return URL(
            string: image
        )
    }
}
