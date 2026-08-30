//
//  Resources.swift
//  TabeMiru
//
//  Created by Abboskhon Rakhimov on 16/08/26.
//

import UIKit

enum Resources {

    // MARK: - Strings

    enum Strings {

        // MARK: - Tab Bar

        enum TabBar {

            static var home: String {
                "tab_home".localized
            }

            static var search: String {
                "tab_search".localized
            }

            static var add: String {
                "tab_add".localized
            }

            static var profile: String {
                "tab_profile".localized
            }
        }

        // MARK: - Navigation Bar

        enum NavBar {

            static var home: String {
                "nav_home".localized
            }

            static var search: String {
                "nav_search".localized
            }

            static var add: String {
                "nav_add".localized
            }

            static var profile: String {
                "nav_profile".localized
            }
        }

        // MARK: - Home

        enum Home {

            static var goodMorning: String {
                "home_good_morning".localized
            }

            static var goodAfternoon: String {
                "home_good_afternoon".localized
            }

            static var goodEvening: String {
                "home_good_evening".localized
            }

            static var categories: String {
                "home_categories".localized
            }

            static var allRestaurants: String {
                "home_all_restaurants".localized
            }

            static var categoryRestaurants: String {
                "home_category_restaurants".localized
            }

            static var featuredRestaurants: String {
                "home_featured_restaurants".localized
            }

            static var popularNearYou: String {
                "home_popular_near_you".localized
            }
        }

        // MARK: - Categories

        enum Category {

            static var all: String {
                "category.all".localized
            }

            // MARK: Cuisines

            static var uzbek: String {
                "category.uzbek".localized
            }

            static var japanese: String {
                "category.japanese".localized
            }

            static var korean: String {
                "category.korean".localized
            }

            static var chinese: String {
                "category.chinese".localized
            }

            static var indian: String {
                "category.indian".localized
            }

            static var italian: String {
                "category.italian".localized
            }

            static var french: String {
                "category.french".localized
            }

            static var american: String {
                "category.american".localized
            }

            static var mexican: String {
                "category.mexican".localized
            }

            static var turkish: String {
                "category.turkish".localized
            }

            static var thai: String {
                "category.thai".localized
            }

            static var vietnamese: String {
                "category.vietnamese".localized
            }

            static var spanish: String {
                "category.spanish".localized
            }

            static var greek: String {
                "category.greek".localized
            }

            static var arabic: String {
                "category.arabic".localized
            }

            static var mediterranean: String {
                "category.mediterranean".localized
            }

            // MARK: Restaurant Types

            static var cafe: String {
                "category.cafe".localized
            }

            static var fastFood: String {
                "category.fast_food".localized
            }

            static var bakery: String {
                "category.bakery".localized
            }

            static var pizzeria: String {
                "category.pizzeria".localized
            }

            static var steakhouse: String {
                "category.steakhouse".localized
            }

            static var seafood: String {
                "category.seafood".localized
            }

            static var barbecue: String {
                "category.barbecue".localized
            }

            static var dessert: String {
                "category.dessert".localized
            }

            static var vegetarian: String {
                "category.vegetarian".localized
            }

            static var vegan: String {
                "category.vegan".localized
            }

            static var other: String {
                "category.other".localized
            }
        }

        // MARK: - Restaurant
        
        
        enum Restaurant {

            static var reviews: String {
                "restaurant_reviews".localized
            }

            static var writeReview: String {
                "restaurant_write_review".localized
            }

            static var addToFavorites: String {
                "restaurant_add_to_favorites".localized
            }

            static var removeFromFavorites: String {
                "restaurant_remove_from_favorites".localized
            }

            static var addedToFavorites: String {
                "restaurant_added_to_favorites".localized
            }

            static var removedFromFavorites: String {
                "restaurant_removed_from_favorites".localized
            }

            static var phone: String {
                "restaurant_phone".localized
            }

            static var website: String {
                "restaurant_website".localized
            }

            static var location: String {
                "restaurant_location".localized
            }

            static var getDirections: String {
                "restaurant_get_directions".localized
            }

            static var openingHours: String {
                "restaurant_opening_hours".localized
            }

            static var openingHoursUnavailable: String {
                "restaurant_opening_hours_unavailable".localized
            }

            static var shareExperience: String {
                "restaurant_share_experience".localized
            }

            static var firstReview: String {
                "restaurant_first_review".localized
            }

            static var coverImage: String {
                "restaurant_cover_image".localized
            }

            static var uploadCover: String {
                "restaurant_upload_cover".localized
            }

            static var uploadCoverHint: String {
                "restaurant_upload_cover_hint".localized
            }

            static var add: String {
                "restaurant_add".localized
            }

            static var edit: String {
                "restaurant_edit".localized
            }

            static var saveChanges: String {
                "restaurant_save_changes".localized
            }

            static var open: String {
                "restaurant_open".localized
            }

            static var closed: String {
                "restaurant_closed".localized
            }
            static func reviewsCount(_ count: Int) -> String {
                let value: String
                
                if count < 1000 {
                    value = "\(count)"
                } else {
                    let thousands = Double(count) / 1000.0
                    
                    if thousands >= 10 {
                        value = String(format: "%.0fK", thousands)
                    } else {
                        value = String(format: "%.1fK", thousands)
                    }
                }
                
                return String(
                    format: "restaurant_reviews_count".localized,
                    value
                )
            }

            static func openingHours(
                opening: String,
                closing: String
            ) -> String {
                String(
                    format: "restaurant_opening_hours_format".localized,
                    opening,
                    closing
                )
            }

            static var firstReviewMessage: String {
                "restaurant_first_review_message".localized
            }

            static var seeAllReviews: String {
                "restaurant_see_all_reviews".localized
            }
        }

        // MARK: - Review

        enum Review {

            static var placeholder: String {
                "review_placeholder".localized
            }

            static var writeReview: String {
                "review_write_review".localized
            }

            static var tapToRate: String {
                "review_tap_to_rate".localized
            }

            static var yourExperience: String {
                "review_your_experience".localized
            }

            static var post: String {
                "review_post".localized
            }

            static var ratingRequired: String {
                "review_rating_required".localized
            }

            static var ratingRequiredMessage: String {
                "review_rating_required_message".localized
            }

            static var required: String {
                "review_required".localized
            }

            static var requiredMessage: String {
                "review_required_message".localized
            }

            static var created: String {
                "review_created".localized
            }

            static var createdMessage: String {
                "review_created_message".localized
            }

            static var failed: String {
                "review_failed".localized
            }

            static var unableToPost: String {
                "review_unable_to_post".localized
            }

            static var loginRequired: String {
                "review_login_required".localized
            }

            static var loginRequiredMessage: String {
                "review_login_required_message".localized
            }

            static var somethingWentWrong: String {
                "review_something_went_wrong".localized
            }

            static var checkConnection: String {
                "review_check_connection".localized
            }

            static var uploadPhoto: String {
                "review_upload_photo".localized
            }

            static var deletePhoto: String {
                "review_delete_photo".localized
            }
        }

        // MARK: - Authentication

        enum Auth {

            static var login: String {
                "auth_login".localized
            }

            static var username: String {
                "auth_username".localized
            }

            static var password: String {
                "auth_password".localized
            }

            static var name: String {
                "auth_name".localized
            }

            static var email: String {
                "auth_email".localized
            }

            static var confirmPassword: String {
                "auth_confirm_password".localized
            }

            static var enterUsername: String {
                "auth_enter_username".localized
            }

            static var enterPassword: String {
                "auth_enter_password".localized
            }

            static var enterName: String {
                "auth_enter_name".localized
            }

            static var enterEmail: String {
                "auth_enter_email".localized
            }

            static var noAccount: String {
                "auth_no_account".localized
            }

            static var signUp: String {
                "auth_sign_up".localized
            }

            static var alreadyHaveAccount: String {
                "auth_already_have_account".localized
            }

            static var invalidCredentials: String {
                "auth_invalid_credentials".localized
            }

            static var createAccount: String {
                "auth_create_account".localized
            }

            static var signupSuccess: String {
                "auth_signup_success".localized
            }

            static var signupSuccessMessage: String {
                "auth_signup_success_message".localized
            }

            static var signupFailed: String {
                "auth_signup_failed".localized
            }

            static var signupFailedMessage: String {
                "auth_signup_failed_message".localized
            }

            static var passwordsDoNotMatch: String {
                "auth_passwords_do_not_match".localized
            }
        }

        // MARK: - My Restaurant

        enum MyRestaurant {

            static var title: String {
                "my_restaurant".localized
            }

            static var addTitle: String {
                "my_restaurant_add_title".localized
            }

            static var addDescription: String {
                "my_restaurant_add_description".localized
            }

            static var addButton: String {
                "my_restaurant_add_button".localized
            }

            static var statistics: String {
                "my_restaurant_statistics".localized
            }

            static var averageRating: String {
                "my_restaurant_average_rating".localized
            }

            static var reviews: String {
                "my_restaurant_reviews".localized
            }

            static var details: String {
                "my_restaurant_details".localized
            }

            static var address: String {
                "my_restaurant_address".localized
            }

            static var phone: String {
                "my_restaurant_phone".localized
            }

            static var website: String {
                "my_restaurant_website".localized
            }

            static var openingHours: String {
                "my_restaurant_opening_hours".localized
            }

            static var description: String {
                "my_restaurant_description".localized
            }

            static var edit: String {
                "my_restaurant_edit".localized
            }
            static var deleteTitle: String {
                "my_restaurant_delete_title".localized
            }

            static var deleteMessage: String {
                "my_restaurant_delete_message".localized
            }

            static var deleteSuccess: String {
                "my_restaurant_delete_success".localized
            }

            static var deleteError: String {
                "my_restaurant_delete_error".localized
            }
            
        }
       
        
        // MARK: - Add Restaurant

        enum AddRestaurant {

            static var addTitle: String {
                "add_restaurant_title".localized
            }

            static var editTitle: String {
                "add_restaurant_edit_title".localized
            }

            static var coverImage: String {
                "add_restaurant_cover_image".localized
            }

            static var uploadPhotoHint: String {
                "add_restaurant_upload_photo_hint".localized
            }

            static var restaurantName: String {
                "add_restaurant_name".localized
            }

            static var restaurantNamePlaceholder: String {
                "add_restaurant_name_placeholder".localized
            }

            static var category: String {
                "add_restaurant_category".localized
            }

            static var categoryPlaceholder: String {
                "add_restaurant_category_placeholder".localized
            }

            static var address: String {
                "add_restaurant_address".localized
            }

            static var addressPlaceholder: String {
                "add_restaurant_address_placeholder".localized
            }

            static var location: String {
                "add_restaurant_location".localized
            }

            static var locationNotSelected: String {
                "add_restaurant_location_not_selected".localized
            }

            static var select: String {
                "add_restaurant_select".localized
            }

            static var phone: String {
                "add_restaurant_phone".localized
            }

            static var phonePlaceholder: String {
                "add_restaurant_phone_placeholder".localized
            }

            static var website: String {
                "add_restaurant_website".localized
            }

            static var websitePlaceholder: String {
                "add_restaurant_website_placeholder".localized
            }

            static var openingTime: String {
                "add_restaurant_opening_time".localized
            }

            static var openingTimePlaceholder: String {
                "add_restaurant_opening_time_placeholder".localized
            }

            static var closingTime: String {
                "add_restaurant_closing_time".localized
            }

            static var closingTimePlaceholder: String {
                "add_restaurant_closing_time_placeholder".localized
            }

            static var description: String {
                "add_restaurant_description".localized
            }

            static var save: String {
                "add_restaurant_save".localized
            }

            static var saveChanges: String {
                "add_restaurant_save_changes".localized
            }

            // MARK: - Validation

            static var missingName: String {
                "add_restaurant_missing_name".localized
            }

            static var missingNameMessage: String {
                "add_restaurant_missing_name_message".localized
            }

            static var missingCategory: String {
                "add_restaurant_missing_category".localized
            }

            static var missingCategoryMessage: String {
                "add_restaurant_missing_category_message".localized
            }

            static var missingAddress: String {
                "add_restaurant_missing_address".localized
            }

            static var missingAddressMessage: String {
                "add_restaurant_missing_address_message".localized
            }

            static var missingLocation: String {
                "add_restaurant_missing_location".localized
            }

            static var missingLocationMessage: String {
                "add_restaurant_missing_location_message".localized
            }

            // MARK: - Errors

            static var pleaseLoginAgain: String {
                "add_restaurant_please_login_again".localized
            }

            static var restaurantNotFound: String {
                "add_restaurant_not_found".localized
            }

            static var somethingWentWrong: String {
                "add_restaurant_something_went_wrong".localized
            }
        }

        // MARK: - Search

        enum Search {

            static var placeholder: String {
                "search_placeholder".localized
            }

            static var popularRestaurants: String {
                "search_popular_restaurants".localized
            }

            static var results: String {
                "search_results".localized
            }
        }

        // MARK: - Profile

        enum Profile {

            static var myActivity: String {
                "my_activity".localized
            }

            static var myReviews: String {
                "my_reviews".localized
            }

            static var myRestaurants: String {
                "my_restaurants".localized
            }

            static var saved: String {
                "saved".localized
            }

            static var settings: String {
                "settings".localized
            }

            static var language: String {
                "language".localized
            }

            static var notifications: String {
                "notifications".localized
            }

            static var other: String {
                "other".localized
            }

            static var about: String {
                "about".localized
            }

            static var logout: String {
                "log_out".localized
            }

            static var edit: String {
                "profile_edit".localized
            }

            static var firstName: String {
                "profile_first_name".localized
            }

            static var lastName: String {
                "profile_last_name".localized
            }

            static var save: String {
                "profile_save".localized
            }
        }

        // MARK: - Language

        enum Language {

            static var title: String {
                "language".localized
            }

            static var select: String {
                "language_select".localized
            }

            static var description: String {
                "language_description".localized
            }

            static var applyImmediately: String {
                "language_apply_immediately".localized
            }

            static var english: String {
                "language_english".localized
            }

            static var uzbek: String {
                "language_uzbek".localized
            }

            static var russian: String {
                "language_russian".localized
            }

            static var japanese: String {
                "language_japanese".localized
            }
        }
        

        // MARK: - Location

        enum Location {

            static var title: String {
                "location".localized
            }

            static var notSelected: String {
                "location_not_selected".localized
            }

            static var select: String {
                "location_select".localized
            }

            static var selectLocation: String {
                "location_select_location".localized
            }

            static var selected: String {
                "location_selected".localized
            }

            static var tapMap: String {
                "location_tap_map".localized
            }

            static var confirm: String {
                "location_confirm".localized
            }

            static var findingAddress: String {
                "location_finding_address".localized
            }

            static var access: String {
                "location_access".localized
            }

            static var accessMessage: String {
                "location_access_message".localized
            }

            static var cancel: String {
                "location_cancel".localized
            }

            static var openSettings: String {
                "location_open_settings".localized
            }
        }

        // MARK: - Validation

        enum Validation {

            static var missingName: String {
                "validation_missing_name".localized
            }

            static var missingNameMessage: String {
                "validation_missing_name_message".localized
            }

            static var missingCategory: String {
                "validation_missing_category".localized
            }

            static var missingCategoryMessage: String {
                "validation_missing_category_message".localized
            }

            static var missingAddress: String {
                "validation_missing_address".localized
            }

            static var missingAddressMessage: String {
                "validation_missing_address_message".localized
            }

            static var missingLocation: String {
                "validation_missing_location".localized
            }

            static var missingLocationMessage: String {
                "validation_missing_location_message".localized
            }
        }

        // MARK: - Common

        enum Common {

            static var all: String {
                "common_all".localized
            }

            static var other: String {
                "common_other".localized
            }

            static var cancel: String {
                "common_cancel".localized
            }

            static var ok: String {
                "common_ok".localized
            }

            static var error: String {
                "common_error".localized
            }

            static var success: String {
                "common_success".localized
            }

            static var save: String {
                "common_save".localized
            }

            static var select: String {
                "common_select".localized
            }

            static var delete: String {
                "common_delete".localized
            }

            static var edit: String {
                "common_edit".localized
            }

            static var back: String {
                "common_back".localized
            }

            static var close: String {
                "common_close".localized
            }

            static var yes: String {
                "common_yes".localized
            }

            static var no: String {
                "common_no".localized
            }

            static var seeAll: String {
                "common_see_all".localized
            }

            static var open: String {
                "common_open".localized
            }

            static var closed: String {
                "common_closed".localized
            }

            static var notProvided: String {
                "common_not_provided".localized
            }

            static var noDescription: String {
                "common_no_description".localized
            }

            static var phone: String {
                "common_phone".localized
            }

            static var website: String {
                "common_website".localized
            }

            static var address: String {
                "common_address".localized
            }

            static var location: String {
                "common_location".localized
            }

            static var description: String {
                "common_description".localized
            }

            static var reviews: String {
                "common_reviews".localized
            }

            static var loading: String {
                "common_loading".localized
            }

            static var somethingWentWrong: String {
                "common_something_went_wrong".localized
            }

            static var share: String {
                "common_share".localized
            }
        }

        // MARK: - Distance

        enum Distance {

            static var meters: String {
                "distance_meters".localized
            }

            static var kilometers: String {
                "distance_kilometers".localized
            }

            static var away: String {
                "distance_away".localized
            }
        }

        // MARK: - Errors

        enum Error {

            static var somethingWentWrong: String {
                "error_something_went_wrong".localized
            }

            static var loginRequired: String {
                "error_login_required".localized
            }

            static var restaurantNotFound: String {
                "error_restaurant_not_found".localized
            }

            static var imagePicker: String {
                "error_image_picker".localized
            }

            static var failedToLoad: String {
                "error_failed_to_load".localized
            }

            static var failedToUpdate: String {
                "error_failed_to_update".localized
            }

            static var failedToCreate: String {
                "error_failed_to_create".localized
            }
        }
    }

    // MARK: - Images

    enum Images {

        enum TabBar {

            static let home =
                UIImage(systemName: "house")

            static let homeSelected =
                UIImage(systemName: "house.fill")

            static let search =
                UIImage(systemName: "magnifyingglass")

            static let myRestaurant =
                UIImage(systemName: "fork.knife")

            static let myRestaurantSelected =
                UIImage(
                    systemName: "fork.knife.circle.fill"
                )

            static let profile =
                UIImage(systemName: "person")

            static let profileSelected =
                UIImage(systemName: "person.fill")
        }

        enum Common {

            static let search =
                UIImage(systemName: "magnifyingglass")

            static let heart =
                UIImage(systemName: "heart")

            static let heartFill =
                UIImage(systemName: "heart.fill")

            static let star =
                UIImage(systemName: "star.fill")

            static let location =
                UIImage(systemName: "location")

            static let clock =
                UIImage(systemName: "clock")

            static let chevronRight =
                UIImage(systemName: "chevron.right")

            static let chevronLeft =
                UIImage(systemName: "chevron.left")

            static let plus =
                UIImage(systemName: "plus")
        }
    }

    // MARK: - Fonts

    enum Fonts {

        enum Manrope {

            static func regular(size: CGFloat) -> UIFont {
                UIFont(
                    name: "Manrope-Regular",
                    size: size
                )
                ?? UIFont.systemFont(
                    ofSize: size
                )
            }

            static func semiBold(size: CGFloat) -> UIFont {
                UIFont(
                    name: "Manrope-SemiBold",
                    size: size
                )
                ?? UIFont.systemFont(
                    ofSize: size,
                    weight: .semibold
                )
            }

            static func bold(size: CGFloat) -> UIFont {
                UIFont(
                    name: "Manrope-Bold",
                    size: size
                )
                ?? UIFont.systemFont(
                    ofSize: size,
                    weight: .bold
                )
            }

            static func extraBold(size: CGFloat) -> UIFont {
                UIFont(
                    name: "Manrope-ExtraBold",
                    size: size
                )
                ?? UIFont.systemFont(
                    ofSize: size,
                    weight: .heavy
                )
            }
        }

        enum Inter {

            static func regular(size: CGFloat) -> UIFont {
                UIFont(
                    name: "Inter-Regular",
                    size: size
                )
                ?? UIFont.systemFont(
                    ofSize: size
                )
            }

            static func medium(size: CGFloat) -> UIFont {
                UIFont(
                    name: "Inter-Medium",
                    size: size
                )
                ?? UIFont.systemFont(
                    ofSize: size,
                    weight: .medium
                )
            }

            static func semiBold(size: CGFloat) -> UIFont {
                UIFont(
                    name: "Inter-SemiBold",
                    size: size
                )
                ?? UIFont.systemFont(
                    ofSize: size,
                    weight: .semibold
                )
            }
        }
    }
}

// MARK: - Localization

extension String {

    var localized: String {
        LocalizationManager.shared.localized(self)
    }
}
