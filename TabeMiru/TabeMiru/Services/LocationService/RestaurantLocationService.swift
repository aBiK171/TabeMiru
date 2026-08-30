//
//  RestaurantLocationService.swift
//  TabeMiru
//
//  Created by Abboskhon Rakhimov on 20/08/26.
//

import Foundation
import CoreLocation

final class RestaurantLocationService:
    NSObject,
    CLLocationManagerDelegate {

    // MARK: - Singleton

    static let shared =
        RestaurantLocationService()

    // MARK: - Location Manager

    private let locationManager =
        CLLocationManager()

    // MARK: - Continuation

    private var locationContinuation:
        CheckedContinuation<CLLocation?, Never>?

    // MARK: - Init

    private override init() {

        super.init()

        locationManager.delegate = self

        locationManager.desiredAccuracy =
            kCLLocationAccuracyHundredMeters
    }

    // MARK: - Request Current Location

    func requestCurrentLocation()
        async -> CLLocation? {

        let status =
            locationManager.authorizationStatus

        switch status {

        case .authorizedWhenInUse,
             .authorizedAlways:

            return await getCurrentLocation()

        case .notDetermined:

            locationManager.requestWhenInUseAuthorization()

            return await waitForAuthorization()

        case .denied,
             .restricted:

            print(
                "❌ Location permission denied."
            )

            return nil

        @unknown default:

            return nil
        }
    }

    // MARK: - Wait For Authorization

    private func waitForAuthorization()
        async -> CLLocation? {

        await withCheckedContinuation {
            continuation in

            self.locationContinuation =
                continuation
        }
    }

    // MARK: - Get Current Location

    private func getCurrentLocation()
        async -> CLLocation? {

        await withCheckedContinuation {
            continuation in

            self.locationContinuation =
                continuation

            locationManager.requestLocation()
        }
    }

    // MARK: - Authorization Changed

    func locationManager(
        _ manager: CLLocationManager,
        didChangeAuthorization status:
            CLAuthorizationStatus
    ) {

        switch status {

        case .authorizedWhenInUse,
             .authorizedAlways:

            print(
                "✅ Location permission granted"
            )

            // Теперь действительно запрашиваем
            // координаты.
            locationManager.requestLocation()

        case .denied,
             .restricted:

            print(
                "❌ Location permission denied"
            )

            locationContinuation?
                .resume(
                    returning: nil
                )

            locationContinuation = nil

        default:

            break
        }
    }

    // MARK: - Location Received

    func locationManager(
        _ manager: CLLocationManager,
        didUpdateLocations locations:
            [CLLocation]
    ) {

        guard let location =
                locations.last
        else {

            locationContinuation?
                .resume(
                    returning: nil
                )

            locationContinuation = nil

            return
        }

        print(
            """
            📍 CURRENT LOCATION
            Latitude: \(location.coordinate.latitude)
            Longitude: \(location.coordinate.longitude)
            """
        )

        locationContinuation?
            .resume(
                returning: location
            )

        locationContinuation = nil
    }

    // MARK: - Location Error

    func locationManager(
        _ manager: CLLocationManager,
        didFailWithError error: Error
    ) {

        print(
            "❌ Location error:",
            error
        )

        locationContinuation?
            .resume(
                returning: nil
            )

        locationContinuation = nil
    }
}
