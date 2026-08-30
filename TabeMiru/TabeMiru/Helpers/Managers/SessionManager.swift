import Foundation

final class SessionManager {
    
    static let shared = SessionManager()
    
    private init() {}
    
    private let tokenKey = "authToken"
    private let userIDKey = "userID"
    private let usernameKey = "username"
    private let nameKey = "name"
    private let emailKey = "email"
    
    var token: String? {
        UserDefaults.standard.string(forKey: tokenKey)
    }
    
    var userID: Int? {
        UserDefaults.standard.object(forKey: userIDKey) as? Int
    }
    
    var username: String? {
        UserDefaults.standard.string(forKey: usernameKey)
    }
    
    var name: String? {
        UserDefaults.standard.string(forKey: nameKey)
    }
    
    var email: String? {
        UserDefaults.standard.string(forKey: emailKey)
    }
    
    var isLoggedIn: Bool {
        token != nil
    }
    
    func saveSession(
        token: String,
        userID: Int,
        username: String,
        name: String,
        email: String
    ) {
        UserDefaults.standard.set(token, forKey: tokenKey)
        UserDefaults.standard.set(userID, forKey: userIDKey)
        UserDefaults.standard.set(username, forKey: usernameKey)
        UserDefaults.standard.set(name, forKey: nameKey)
        UserDefaults.standard.set(email, forKey: emailKey)
    }
    
    func logout() {
        UserDefaults.standard.removeObject(forKey: tokenKey)
        UserDefaults.standard.removeObject(forKey: userIDKey)
        UserDefaults.standard.removeObject(forKey: usernameKey)
        UserDefaults.standard.removeObject(forKey: nameKey)
        UserDefaults.standard.removeObject(forKey: emailKey)
    }
}
