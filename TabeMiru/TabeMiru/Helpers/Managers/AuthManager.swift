//
//  AuthManager.swift
//  TabeMiru
//
//  Created by Abboskhon Rakhimov on 20/08/26.
//

import Foundation

final class AuthManager {

    static let shared = AuthManager()

    private init() {}

    private let tokenKey = "auth_token"
    private let userIDKey = "user_id"

    var token: String? {
        UserDefaults.standard.string(forKey: tokenKey)
    }

    var userID: Int? {
        UserDefaults.standard.object(forKey: userIDKey) as? Int
    }

    var isLoggedIn: Bool {
        token != nil
    }

    func saveAuth(token: String, userID: Int) {
        UserDefaults.standard.set(token, forKey: tokenKey)
        UserDefaults.standard.set(userID, forKey: userIDKey)
    }

    func logout() {
        UserDefaults.standard.removeObject(forKey: tokenKey)
        UserDefaults.standard.removeObject(forKey: userIDKey)
    }
}
