//
//  NetworkService.swift
//  TabeMiru
//
//  Created by Abboskhon Rakhimov on 18/08/26.
//

import UIKit
import Foundation

final class NetworkService {

    // MARK: - Base URL

    private let baseURL = "http://127.0.0.1:8000"

    // MARK: - Private Helpers

    func makeURL(
        _ path: String
    ) throws -> URL {

        guard let url = URL(
            string: "\(baseURL)\(path)"
        ) else {

            throw NetworkError.serverError(
                "Invalid URL."
            )
        }

        return url
    }

    func addAuthorization(
        to request: inout URLRequest
    ) throws {

        guard let token =
                SessionManager.shared.token,
              !token.isEmpty
        else {

            throw NetworkError.unauthorized
        }

        request.setValue(
            "Token \(token)",
            forHTTPHeaderField: "Authorization"
        )
    }

    func validateResponse(
        _ response: URLResponse
    ) throws -> HTTPURLResponse {

        guard let httpResponse =
                response as? HTTPURLResponse
        else {

            throw NetworkError.badResponse
        }

        if httpResponse.statusCode == 401 {

            throw NetworkError.unauthorized
        }

        if httpResponse.statusCode == 404 {

            throw NetworkError.notFound
        }

        guard 200..<300 ~= httpResponse.statusCode
        else {

            throw NetworkError.serverError(
                "Server returned status \(httpResponse.statusCode)."
            )
        }

        return httpResponse
    }

    private func decoder() -> JSONDecoder {

        let decoder = JSONDecoder()

        decoder.keyDecodingStrategy =
            .convertFromSnakeCase

        return decoder
    }

    // MARK: - Fetch Restaurants

    func fetchRestaurants()
        async throws -> [Restaurant] {

        let url = try makeURL(
            "/api/restaurants/"
        )

        let (
            data,
            response
        ) = try await URLSession.shared.data(
            from: url
        )

        let httpResponse =
            try validateResponse(response)


        return try decoder().decode(
            [Restaurant].self,
            from: data
        )
    }

    // MARK: - Fetch Reviews

    func fetchReviews(
        restaurantID: Int
    ) async throws -> [Review] {

        let url = try makeURL(
            "/api/restaurants/\(restaurantID)/reviews/"
        )

        var request =
            URLRequest(
                url: url
            )

        request.httpMethod =
            "GET"

        let (
            data,
            response
        ) = try await URLSession.shared.data(
            for: request
        )

        let httpResponse =
            try validateResponse(response)

        print(
            "📡 Reviews status:",
            httpResponse.statusCode
        )

        return try decoder().decode(
            [Review].self,
            from: data
        )
    }

    // MARK: - Create Review

    func createReview(
        restaurantID: Int,
        rating: Int,
        text: String
    ) async throws -> Review {

        let url = try makeURL(
            "/api/restaurants/\(restaurantID)/reviews/"
        )

        var request =
            URLRequest(
                url: url
            )

        request.httpMethod =
            "POST"

        request.setValue(
            "application/json",
            forHTTPHeaderField: "Content-Type"
        )

        try addAuthorization(
            to: &request
        )

        let body: [String: Any] = [
            "rating": rating,
            "text": text
        ]

        request.httpBody =
            try JSONSerialization.data(
                withJSONObject: body
            )

        let (
            data,
            response
        ) = try await URLSession.shared.data(
            for: request
        )

        let httpResponse =
            try validateResponse(response)

        print(
            "📡 Review POST status:",
            httpResponse.statusCode
        )

        print(
            "📡 Review response:",
            String(
                data: data,
                encoding: .utf8
            ) ?? "No response"
        )

        return try decoder().decode(
            Review.self,
            from: data
        )
    }

    // MARK: - Login

    func login(
        username: String,
        password: String
    ) async throws -> LoginResponse {

        let url = try makeURL(
            "/api/restaurants/login/"
        )

        var request =
            URLRequest(
                url: url
            )

        request.httpMethod =
            "POST"

        request.setValue(
            "application/json",
            forHTTPHeaderField: "Content-Type"
        )

        let body: [String: String] = [
            "username": username,
            "password": password
        ]

        request.httpBody =
            try JSONSerialization.data(
                withJSONObject: body
            )

        let (
            data,
            response
        ) = try await URLSession.shared.data(
            for: request
        )

        guard let httpResponse =
                response as? HTTPURLResponse
        else {

            throw NetworkError.badResponse
        }

        print(
            "📡 Login status:",
            httpResponse.statusCode
        )

        print(
            "📡 Login response:",
            String(
                data: data,
                encoding: .utf8
            ) ?? "No response"
        )

        switch httpResponse.statusCode {

        case 200...299:

            let loginDecoder =
                JSONDecoder()

            return try loginDecoder.decode(
                LoginResponse.self,
                from: data
            )

        case 401:

            throw NetworkError.unauthorized

        case 404:

            throw NetworkError.notFound

        case 500...599:

            throw NetworkError.serverError(
                String(
                    data: data,
                    encoding: .utf8
                ) ?? "Server error."
            )

        default:

            throw NetworkError.serverError(
                String(
                    data: data,
                    encoding: .utf8
                ) ?? "Login failed."
            )
        }
    }

    // MARK: - Upload Review Photo

    func uploadReviewPhoto(
        reviewID: Int,
        image: UIImage
    ) async throws -> ReviewPhoto {

        let url = try makeURL(
            "/api/restaurants/reviews/\(reviewID)/photos/"
        )

        guard let imageData =
                image.jpegData(
                    compressionQuality: 0.8
                )
        else {

            throw NetworkError.serverError(
                "Failed to convert image to JPEG."
            )
        }

        var request =
            URLRequest(
                url: url
            )

        request.httpMethod =
            "POST"

        try addAuthorization(
            to: &request
        )

        let boundary =
            "Boundary-\(UUID().uuidString)"

        request.setValue(
            "multipart/form-data; boundary=\(boundary)",
            forHTTPHeaderField: "Content-Type"
        )

        var body =
            Data()

        body.append(
            "--\(boundary)\r\n"
                .data(using: .utf8)!
        )

        body.append(
            "Content-Disposition: form-data; name=\"image\"; filename=\"review.jpg\"\r\n"
                .data(using: .utf8)!
        )

        body.append(
            "Content-Type: image/jpeg\r\n\r\n"
                .data(using: .utf8)!
        )

        body.append(
            imageData
        )

        body.append(
            "\r\n--\(boundary)--\r\n"
                .data(using: .utf8)!
        )

        request.httpBody =
            body

        let (
            data,
            response
        ) = try await URLSession.shared.data(
            for: request
        )

        let httpResponse =
            try validateResponse(response)

        print(
            "📸 Review photo status:",
            httpResponse.statusCode
        )

        print(
            "📸 Review photo response:",
            String(
                data: data,
                encoding: .utf8
            ) ?? "No response"
        )

        return try decoder().decode(
            ReviewPhoto.self,
            from: data
        )
    }
}

// MARK: - My Restaurant

extension NetworkService {

    func fetchMyRestaurant()
        async throws -> Restaurant {

        let url = try makeURL(
            "/api/restaurants/my/"
        )

        var request =
            URLRequest(
                url: url
            )

        request.httpMethod =
            "GET"

        try addAuthorization(
            to: &request
        )

        let (
            data,
            response
        ) = try await URLSession.shared.data(
            for: request
        )

        let httpResponse =
            try validateResponse(response)

        print(
            "📡 My restaurant status:",
            httpResponse.statusCode
        )

        print(
            "📡 My restaurant response:",
            String(
                data: data,
                encoding: .utf8
            ) ?? "No response"
        )

        return try decoder().decode(
            Restaurant.self,
            from: data
        )
    }
}

// MARK: - Create Restaurant

extension NetworkService {

    func createRestaurant(
        name: String,
        category: String,
        address: String,
        latitude: Double,
        longitude: Double,
        phone: String,
        website: String,
        openingTime: String?,
        closingTime: String?,
        description: String
    ) async throws -> Restaurant {

        let url = try makeURL(
            "/api/restaurants/create/"
        )

        var request =
            URLRequest(
                url: url
            )

        request.httpMethod =
            "POST"

        request.setValue(
            "application/json",
            forHTTPHeaderField: "Content-Type"
        )

        try addAuthorization(
            to: &request
        )

        var body: [String: Any] = [

            "name": name,

            "category": category,

            "address": address,

            "latitude": latitude,

            "longitude": longitude,

            "phone": phone,

            "description": description
        ]

        // MARK: Website

        let trimmedWebsite =
            website.trimmingCharacters(
                in: .whitespacesAndNewlines
            )

        if !trimmedWebsite.isEmpty {

            if trimmedWebsite.hasPrefix("http://") ||
                trimmedWebsite.hasPrefix("https://") {

                body["website"] =
                    trimmedWebsite

            } else {

                body["website"] =
                    "https://\(trimmedWebsite)"
            }
        }

        // MARK: Opening Time

        if let openingTime,
           !openingTime.isEmpty {

            body["opening_time"] =
                openingTime
        }

        // MARK: Closing Time

        if let closingTime,
           !closingTime.isEmpty {

            body["closing_time"] =
                closingTime
        }

        request.httpBody =
            try JSONSerialization.data(
                withJSONObject: body
            )

        let (
            data,
            response
        ) = try await URLSession.shared.data(
            for: request
        )

        let httpResponse =
            try validateResponse(response)

        print(
            "📡 Create restaurant status:",
            httpResponse.statusCode
        )

        print(
            "📡 Create restaurant response:",
            String(
                data: data,
                encoding: .utf8
            ) ?? "No response"
        )

        return try decoder().decode(
            Restaurant.self,
            from: data
        )
    }
}

// MARK: - Update Restaurant

extension NetworkService {

    func updateRestaurant(
        name: String,
        category: String,
        address: String,
        latitude: Double,
        longitude: Double,
        phone: String,
        website: String,
        openingTime: String?,
        closingTime: String?,
        description: String
    ) async throws -> Restaurant {

        let url = try makeURL(
            "/api/restaurants/update/"
        )

        var request =
            URLRequest(
                url: url
            )

        request.httpMethod =
            "PATCH"

        request.setValue(
            "application/json",
            forHTTPHeaderField: "Content-Type"
        )

        try addAuthorization(
            to: &request
        )

        var body: [String: Any] = [

            "name": name,

            "category": category,

            "address": address,

            "latitude": latitude,

            "longitude": longitude,

            "phone": phone,

            "description": description
        ]

        // MARK: Website

        let trimmedWebsite =
            website.trimmingCharacters(
                in: .whitespacesAndNewlines
            )

        if !trimmedWebsite.isEmpty {

            if trimmedWebsite.hasPrefix("http://") ||
                trimmedWebsite.hasPrefix("https://") {

                body["website"] =
                    trimmedWebsite

            } else {

                body["website"] =
                    "https://\(trimmedWebsite)"
            }
        }

        // MARK: Opening Time

        if let openingTime,
           !openingTime.isEmpty {

            body["opening_time"] =
                openingTime
        }

        // MARK: Closing Time

        if let closingTime,
           !closingTime.isEmpty {

            body["closing_time"] =
                closingTime
        }

        request.httpBody =
            try JSONSerialization.data(
                withJSONObject: body
            )

        let (
            data,
            response
        ) = try await URLSession.shared.data(
            for: request
        )

        let httpResponse =
            try validateResponse(response)

        print(
            "📡 Update restaurant status:",
            httpResponse.statusCode
        )

        print(
            "📡 Update restaurant response:",
            String(
                data: data,
                encoding: .utf8
            ) ?? "No response"
        )

        return try decoder().decode(
            Restaurant.self,
            from: data
        )
    }
}

// MARK: - Upload Restaurant Cover Image

extension NetworkService {

    func uploadRestaurantCoverImage(
        image: UIImage
    ) async throws {

        let url = try makeURL(
            "/api/restaurants/update/image/"
        )

        guard let imageData =
                image.jpegData(
                    compressionQuality: 0.8
                )
        else {

            throw NetworkError.serverError(
                "Could not convert image to JPEG."
            )
        }

        var request =
            URLRequest(
                url: url
            )

        request.httpMethod =
            "PATCH"

        try addAuthorization(
            to: &request
        )

        let boundary =
            "Boundary-\(UUID().uuidString)"

        request.setValue(
            "multipart/form-data; boundary=\(boundary)",
            forHTTPHeaderField: "Content-Type"
        )

        var body =
            Data()

        // MARK: Multipart Header

        body.append(
            "--\(boundary)\r\n"
                .data(using: .utf8)!
        )

        body.append(
            "Content-Disposition: form-data; name=\"image\"; filename=\"cover.jpg\"\r\n"
                .data(using: .utf8)!
        )

        body.append(
            "Content-Type: image/jpeg\r\n\r\n"
                .data(using: .utf8)!
        )

        // MARK: Image

        body.append(
            imageData
        )

        // MARK: Footer

        body.append(
            "\r\n--\(boundary)--\r\n"
                .data(using: .utf8)!
        )

        request.httpBody =
            body

        print(
            "🖼️ Upload restaurant cover image"
        )

        print(
            "🖼️ URL:",
            url.absoluteString
        )

        let (
            data,
            response
        ) = try await URLSession.shared.data(
            for: request
        )

        let httpResponse =
            try validateResponse(response)

        print(
            "🖼️ Cover image status:",
            httpResponse.statusCode
        )

        print(
            "🖼️ Cover image response:",
            String(
                data: data,
                encoding: .utf8
            ) ?? "No response"
        )

        // IMPORTANT:
        // We intentionally DO NOT decode
        // the response into Restaurant.
        //
        // The endpoint is only responsible
        // for uploading the image.
        //
        // HTTP 2xx means upload succeeded.

        print(
            "✅ Cover image upload completed successfully"
        )
    }
}

// MARK: - Signup

extension NetworkService {

    func signup(
        username: String,
        password: String,
        email: String,
        name: String
    ) async throws -> SignupResponse {

        let url = try makeURL(
            "/api/restaurants/signup/"
        )

        var request =
            URLRequest(
                url: url
            )

        request.httpMethod =
            "POST"

        request.setValue(
            "application/json",
            forHTTPHeaderField: "Content-Type"
        )

        let body: [String: String] = [
            "username": username,
            "password": password,
            "email": email,
            "name": name
        ]

        request.httpBody =
            try JSONSerialization.data(
                withJSONObject: body
            )

        let (
            data,
            response
        ) = try await URLSession.shared.data(
            for: request
        )

        guard let httpResponse =
                response as? HTTPURLResponse
        else {

            throw NetworkError.badResponse
        }

        print(
            "📡 Signup status:",
            httpResponse.statusCode
        )

        print(
            "📡 Signup response:",
            String(
                data: data,
                encoding: .utf8
            ) ?? "No response"
        )

        switch httpResponse.statusCode {

        case 200...299:

            let signupDecoder =
                JSONDecoder()

            return try signupDecoder.decode(
                SignupResponse.self,
                from: data
            )

        case 400:

            throw NetworkError.serverError(
                String(
                    data: data,
                    encoding: .utf8
                ) ?? "Invalid signup data."
            )

        case 401:

            throw NetworkError.unauthorized

        case 404:

            throw NetworkError.notFound

        case 500...599:

            throw NetworkError.serverError(
                String(
                    data: data,
                    encoding: .utf8
                ) ?? "Server error."
            )

        default:

            throw NetworkError.serverError(
                String(
                    data: data,
                    encoding: .utf8
                ) ?? "Signup failed."
            )
        }
    }
}

// MARK: - Profile

extension NetworkService {

    func fetchProfile()
        async throws -> ProfileResponse {

        let url = try makeURL(
            "/api/restaurants/profile/"
        )

        var request =
            URLRequest(
                url: url
            )

        request.httpMethod =
            "GET"

        if let token =
            SessionManager.shared.token {

            request.setValue(
                "Token \(token)",
                forHTTPHeaderField:
                    "Authorization"
            )
        }

        let (
            data,
            response
        ) = try await URLSession.shared.data(
            for: request
        )

        guard let httpResponse =
                response as? HTTPURLResponse
        else {

            throw NetworkError.badResponse
        }


        switch httpResponse.statusCode {

        case 200:

            return try decoder().decode(
                ProfileResponse.self,
                from: data
            )

        case 401:

            throw NetworkError.unauthorized

        case 404:

            throw NetworkError.notFound

        case 500...599:

            throw NetworkError.serverError(
                String(
                    data: data,
                    encoding: .utf8
                )
                ?? "Server error."
            )

        default:

            throw NetworkError.serverError(
                String(
                    data: data,
                    encoding: .utf8
                )
                ?? "Failed to fetch profile."
            )
        }
    }

    func updateProfile(
        firstName: String,
        lastName: String
    ) async throws -> ProfileResponse {

        let url = try makeURL(
            "/api/restaurants/profile/"
        )

        var request =
            URLRequest(
                url: url
            )

        request.httpMethod =
            "PATCH"

        request.setValue(
            "application/json",
            forHTTPHeaderField:
                "Content-Type"
        )

        if let token =
            SessionManager.shared.token {

            request.setValue(
                "Token \(token)",
                forHTTPHeaderField:
                    "Authorization"
            )
        }

        let body: [String: String] = [
            "first_name": firstName,
            "last_name": lastName
        ]

        request.httpBody =
            try JSONSerialization.data(
                withJSONObject: body
            )

        let (
            data,
            response
        ) = try await URLSession.shared.data(
            for: request
        )

        guard let httpResponse =
                response as? HTTPURLResponse
        else {

            throw NetworkError.badResponse
        }

        print(
            "📡 Update profile status:",
            httpResponse.statusCode
        )

        print(
            "📡 Update profile response:",
            String(
                data: data,
                encoding: .utf8
            ) ?? "No response"
        )

        switch httpResponse.statusCode {

        case 200:

            return try decoder().decode(
                ProfileResponse.self,
                from: data
            )

        case 400:

            throw NetworkError.serverError(
                String(
                    data: data,
                    encoding: .utf8
                )
                ?? "Invalid profile data."
            )

        case 401:

            throw NetworkError.unauthorized

        case 404:

            throw NetworkError.notFound

        case 500...599:

            throw NetworkError.serverError(
                String(
                    data: data,
                    encoding: .utf8
                )
                ?? "Server error."
            )

        default:

            throw NetworkError.serverError(
                String(
                    data: data,
                    encoding: .utf8
                )
                ?? "Failed to update profile."
            )
        }
    }
}

// MARK: - Update Review

extension NetworkService {

    func updateReview(
        reviewID: Int,
        rating: Int,
        text: String
    ) async throws -> Review {

        let url = try makeURL(
            "/api/restaurants/reviews/\(reviewID)/"
        )

        var request =
            URLRequest(
                url: url
            )

        request.httpMethod =
            "PATCH"

        request.setValue(
            "application/json",
            forHTTPHeaderField:
                "Content-Type"
        )

        try addAuthorization(
            to: &request
        )

        let body: [String: Any] = [
            "rating": rating,
            "text": text
        ]

        request.httpBody =
            try JSONSerialization.data(
                withJSONObject: body
            )

        let (
            data,
            response
        ) = try await URLSession.shared.data(
            for: request
        )

        let httpResponse =
            try validateResponse(
                response
            )

        print(
            "📡 Update review status:",
            httpResponse.statusCode
        )

        print(
            "📡 Update review response:",
            String(
                data: data,
                encoding: .utf8
            ) ?? "No response"
        )

        return try decoder().decode(
            Review.self,
            from: data
        )
    }
}

// MARK: - My Reviews

extension NetworkService {

    func fetchMyReviews()
        async throws -> [Review] {

        let url = try makeURL(
            "/api/restaurants/reviews/"
        )

        var request =
            URLRequest(
                url: url
            )

        request.httpMethod =
            "GET"

        try addAuthorization(
            to: &request
        )

        let (
            data,
            response
        ) = try await URLSession.shared.data(
            for: request
        )

        let httpResponse =
            try validateResponse(
                response
            )

        print(
            "📡 My reviews status:",
            httpResponse.statusCode
        )

        print(
            "📡 My reviews response:",
            String(
                data: data,
                encoding: .utf8
            ) ?? "No response"
        )

        return try decoder().decode(
            [Review].self,
            from: data
        )
    }
}

// MARK: - Avatar

extension NetworkService {

    func uploadAvatar(
        imageData: Data
    ) async throws -> ProfileResponse {

        let url = try makeURL(
            "/api/restaurants/profile/avatar/"
        )

        var request =
            URLRequest(
                url: url
            )

        request.httpMethod =
            "PATCH"

        if let token =
            SessionManager.shared.token {

            request.setValue(
                "Token \(token)",
                forHTTPHeaderField:
                    "Authorization"
            )
        }

        let boundary =
            "Boundary-\(UUID().uuidString)"

        request.setValue(
            "multipart/form-data; boundary=\(boundary)",
            forHTTPHeaderField:
                "Content-Type"
        )

        var body =
            Data()

        body.append(
            "--\(boundary)\r\n"
                .data(using: .utf8)!
        )

        body.append(
            "Content-Disposition: form-data; name=\"avatar\"; filename=\"avatar.jpg\"\r\n"
                .data(using: .utf8)!
        )

        body.append(
            "Content-Type: image/jpeg\r\n\r\n"
                .data(using: .utf8)!
        )

        body.append(
            imageData
        )

        body.append(
            "\r\n--\(boundary)--\r\n"
                .data(using: .utf8)!
        )

        request.httpBody =
            body

        let (
            data,
            response
        ) = try await URLSession.shared.data(
            for: request
        )

        guard let httpResponse =
                response as? HTTPURLResponse
        else {

            throw NetworkError.badResponse
        }

        print(
            "📡 Avatar upload status:",
            httpResponse.statusCode
        )

        print(
            "📡 Avatar response:",
            String(
                data: data,
                encoding: .utf8
            ) ?? "No response"
        )

        switch httpResponse.statusCode {

        case 200:

            return try decoder().decode(
                ProfileResponse.self,
                from: data
            )

        case 401:

            throw NetworkError.unauthorized

        case 400...499:

            throw NetworkError.serverError(
                String(
                    data: data,
                    encoding: .utf8
                )
                ?? "Avatar upload failed."
            )

        case 500...599:

            throw NetworkError.serverError(
                String(
                    data: data,
                    encoding: .utf8
                )
                ?? "Server error."
            )

        default:

            throw NetworkError.serverError(
                "Avatar upload failed."
            )
        }
    }
}

// MARK: - Delete My Restaurant

extension NetworkService {

    func deleteMyRestaurant()
        async throws {

        let url = try makeURL(
            "/api/restaurants/delete/"
        )

        var request =
            URLRequest(
                url: url
            )

        request.httpMethod =
            "DELETE"

        try addAuthorization(
            to: &request
        )

        let (
            data,
            response
        ) = try await URLSession.shared.data(
            for: request
        )

        let httpResponse =
            try validateResponse(
                response
            )

        print(
            "📡 Delete restaurant status:",
            httpResponse.statusCode
        )

        print(
            "📡 Delete restaurant response:",
            String(
                data: data,
                encoding: .utf8
            ) ?? "No response"
        )
    }
}
