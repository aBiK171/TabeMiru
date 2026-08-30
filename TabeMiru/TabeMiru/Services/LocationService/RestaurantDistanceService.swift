//
//  RestaurantDistanceService.swift
//  TabeMiru
//
//  Created by Abboskhon Rakhimov on 20/08/26.
//

import Foundation
import CoreLocation

final class RestaurantDistanceService {

    // MARK: - Singleton

    static let shared =
        RestaurantDistanceService()

    private init() {}

    // MARK: - Distance

    func distance(
        from userLocation: CLLocation,
        to restaurant: Restaurant
    ) -> String {

        // Защита от некорректных координат
        guard
            restaurant.latitude != 0,
            restaurant.longitude != 0
        else {
            return "—"
        }

        let restaurantLocation =
            CLLocation(
                latitude: restaurant.latitude,
                longitude: restaurant.longitude
            )

        let distanceInMeters =
            userLocation.distance(
                from: restaurantLocation
            )

        return formatDistance(
            distanceInMeters
        )
    }

    // MARK: - Format

    private func formatDistance(
        _ meters: CLLocationDistance
    ) -> String {

        if meters < 1000 {

            return "\(Int(meters.rounded())) m"

        } else {

            let kilometers =
                meters / 1000

            return String(
                format: "%.1f km",
                kilometers
            )
        }
    }
    
    func distanceInMeters(
        from location: CLLocation,
        to restaurant: Restaurant
    ) -> CLLocationDistance {

        let restaurantLocation =
            CLLocation(
                latitude: restaurant.latitude,
                longitude: restaurant.longitude
            )

        return location.distance(
            from: restaurantLocation
        )
    }
}
