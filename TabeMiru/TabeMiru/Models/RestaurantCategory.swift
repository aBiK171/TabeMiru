//
//  RestaurantCategory.swift
//  TabeMiru
//

import Foundation

enum RestaurantCategory: String, CaseIterable {

    // MARK: - Cuisines

    case uzbek = "Uzbek"
    case japanese = "Japanese"
    case korean = "Korean"
    case chinese = "Chinese"
    case indian = "Indian"
    case italian = "Italian"
    case french = "French"
    case american = "American"
    case mexican = "Mexican"
    case turkish = "Turkish"
    case thai = "Thai"
    case vietnamese = "Vietnamese"
    case spanish = "Spanish"
    case greek = "Greek"
    case arabic = "Arabic"
    case mediterranean = "Mediterranean"

    // MARK: - Restaurant Types

    case cafe = "Cafe"
    case fastFood = "Fast Food"
    case bakery = "Bakery"
    case pizzeria = "Pizzeria"
    case steakhouse = "Steakhouse"
    case seafood = "Seafood"
    case barbecue = "Barbecue"
    case dessert = "Dessert"
    case vegetarian = "Vegetarian"
    case vegan = "Vegan"

    // MARK: - Localization

    var localizedTitle: String {

        switch self {

        case .uzbek:
            Resources.Strings.Category.uzbek

        case .japanese:
            Resources.Strings.Category.japanese

        case .korean:
            Resources.Strings.Category.korean

        case .chinese:
            Resources.Strings.Category.chinese

        case .indian:
            Resources.Strings.Category.indian

        case .italian:
            Resources.Strings.Category.italian

        case .french:
            Resources.Strings.Category.french

        case .american:
            Resources.Strings.Category.american

        case .mexican:
            Resources.Strings.Category.mexican

        case .turkish:
            Resources.Strings.Category.turkish

        case .thai:
            Resources.Strings.Category.thai

        case .vietnamese:
            Resources.Strings.Category.vietnamese

        case .spanish:
            Resources.Strings.Category.spanish

        case .greek:
            Resources.Strings.Category.greek

        case .arabic:
            Resources.Strings.Category.arabic

        case .mediterranean:
            Resources.Strings.Category.mediterranean

        case .cafe:
            Resources.Strings.Category.cafe

        case .fastFood:
            Resources.Strings.Category.fastFood

        case .bakery:
            Resources.Strings.Category.bakery

        case .pizzeria:
            Resources.Strings.Category.pizzeria

        case .steakhouse:
            Resources.Strings.Category.steakhouse

        case .seafood:
            Resources.Strings.Category.seafood

        case .barbecue:
            Resources.Strings.Category.barbecue

        case .dessert:
            Resources.Strings.Category.dessert

        case .vegetarian:
            Resources.Strings.Category.vegetarian

        case .vegan:
            Resources.Strings.Category.vegan
        }
    }
}
