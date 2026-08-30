//
//  AuthService.swift
//  TabeMiru
//
//  Created by Abboskhon Rakhimov on 18/08/26.
//

import Foundation

final class AuthService {
    
    static let shared = AuthService()
    
    private let baseURL = "http://127.0.0.1:8000"
    
    private init() {}
    
    
    func login(
        username: String,
        password: String
    ) async throws -> String {
        
        guard let url = URL(
            string: "\(baseURL)/api/login/"
        ) else {
            throw URLError(.badURL)
        }
        
        var request = URLRequest(url: url)
        
        request.httpMethod = "POST"
        
        request.setValue(
            "application/json",
            forHTTPHeaderField: "Content-Type"
        )
        
        let body = [
            "username": username,
            "password": password
        ]
        
        request.httpBody = try JSONSerialization.data(
            withJSONObject: body
        )
        
        let (data, response) = try await URLSession.shared.data(
            for: request
        )
        
        guard let httpResponse = response as? HTTPURLResponse else {
            throw URLError(.badServerResponse)
        }
        
        guard 200..<300 ~= httpResponse.statusCode else {
            
            print(
                "❌ Login status:",
                httpResponse.statusCode
            )
            
            if let responseText = String(
                data: data,
                encoding: .utf8
            ) {
                print(
                    "❌ Login response:",
                    responseText
                )
            }
            
            throw URLError(.userAuthenticationRequired)
        }
        
        let decoder = JSONDecoder()
        
        let result = try decoder.decode(
            LoginResponse.self,
            from: data
        )
        
        UserDefaults.standard.set(
            result.token,
            forKey: "authToken"
        )
        
        UserDefaults.standard.set(
            result.userID,
            forKey: "userID"
        )
        
        UserDefaults.standard.set(
            result.username,
            forKey: "username"
        )
        
        return result.token
    }
}



