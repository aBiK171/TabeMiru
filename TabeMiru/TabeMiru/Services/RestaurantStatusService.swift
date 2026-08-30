//
//  RestaurantStatusService.swift
//  TabeMiru
//

import Foundation

final class RestaurantStatusService {

    static let shared = RestaurantStatusService()

    private init() {}

    // MARK: - Public

    func isOpen(
        openingTime: String?,
        closingTime: String?
    ) -> Bool {

        guard
            let openingTime,
            let closingTime
        else {
            return false
        }

        guard
            let openingMinutes = convertToMinutes(openingTime),
            let closingMinutes = convertToMinutes(closingTime)
        else {
            return false
        }

        let calendar = Calendar.current

        let now = Date()

        let hour =
            calendar.component(
                .hour,
                from: now
            )

        let minute =
            calendar.component(
                .minute,
                from: now
            )

        let currentMinutes =
            hour * 60 + minute

        // MARK: - Same day
        //
        // Example:
        // 10:00 - 22:00

        if openingMinutes < closingMinutes {

            return currentMinutes >= openingMinutes &&
                   currentMinutes < closingMinutes
        }

        // MARK: - Overnight
        //
        // Example:
        // 18:00 - 02:00
        //
        // Open:
        // 18:00 -> 23:59
        // 00:00 -> 01:59

        if openingMinutes > closingMinutes {

            return currentMinutes >= openingMinutes ||
                   currentMinutes < closingMinutes
        }

        // MARK: - Same opening/closing time
        //
        // Example:
        // 00:00 - 00:00
        //
        // Treat as closed.

        return false
    }

    // MARK: - Convert Time

    private func convertToMinutes(
        _ time: String
    ) -> Int? {

        let cleanedTime =
            time
                .trimmingCharacters(
                    in: .whitespacesAndNewlines
                )

        // Supports:
        // 10:00
        // 10:00:00

        let components =
            cleanedTime.split(
                separator: ":"
            )

        guard components.count >= 2 else {
            return nil
        }

        guard
            let hour = Int(components[0]),
            let minute = Int(components[1])
        else {
            return nil
        }

        guard
            hour >= 0,
            hour <= 23,
            minute >= 0,
            minute <= 59
        else {
            return nil
        }

        return hour * 60 + minute
    }
}
