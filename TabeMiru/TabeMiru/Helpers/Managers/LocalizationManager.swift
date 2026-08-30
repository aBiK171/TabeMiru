//
//  LocalizationManager.swift
//  TabeMiru
//

import Foundation

final class LocalizationManager {

    // MARK: - Singleton

    static let shared = LocalizationManager()

    private init() {}

    // MARK: - Keys

    private let languageKey = "selectedLanguage"

    // MARK: - Supported Languages

    enum Language: String, CaseIterable {

        case english = "en"
        case uzbek = "uz-UZ"
        case russian = "ru"
        case japanese = "ja"

        var displayName: String {

            switch self {

            case .english:
                return "English"

            case .uzbek:
                return "Uzbek"

            case .russian:
                return "Russian"

            case .japanese:
                return "Japanese"
            }
        }

        var localizedDisplayName: String {
            switch self {

            case .english:
                return L("english")

            case .uzbek:
                return L("uzbek")

            case .russian:
                return L("russian")

            case .japanese:
                return L("japanese")
            }
        }
    }

    // MARK: - Current Language

    var currentLanguage: Language {

        let savedLanguage =
            UserDefaults.standard.string(
                forKey: languageKey
            )


        guard let savedLanguage else {
            return .english
        }

        return Language(
            rawValue: savedLanguage
        ) ?? .english
    }

    // MARK: - Set Language

    func setLanguage(
        _ language: Language
    ) {

        UserDefaults.standard.set(
            language.rawValue,
            forKey: languageKey
        )

        NotificationCenter.default.post(
            name: .languageDidChange,
            object: nil
        )
    }

    // MARK: - Localized String

    func localized(_ key: String) -> String {

        let language = currentLanguage.rawValue


        guard let path = Bundle.main.path(
            forResource: language,
            ofType: "lproj"
        ) else {
            print("❌ LPROJ NOT FOUND:", language)
            return key
        }

       

        guard let bundle = Bundle(path: path) else {
            print("❌ BUNDLE FAILED")
            return key
        }

        let result = NSLocalizedString(
            key,
            tableName: "Localizable",
            bundle: bundle,
            value: key,
            comment: ""
        )

       

        return result
    }
}

// MARK: - Notification

extension Notification.Name {

    static let languageDidChange =
        Notification.Name(
            "languageDidChange"
        )
}

// MARK: - Helper

func L(
    _ key: String
) -> String {

    return LocalizationManager.shared.localized(key)
}
