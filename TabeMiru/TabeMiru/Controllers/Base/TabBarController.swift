//
//  TabBarController.swift
//  TabeMiru
//
//  Created by Abboskhon Rakhimov on 16/08/26.
//

import UIKit

enum Tabs: Int {
    case home
    case search
    case add
    case profile
}

final class TabBarController: UITabBarController {

    // MARK: - Init

    init() {
        super.init(
            nibName: nil,
            bundle: nil
        )

        configure()
    }

    required init?(
        coder: NSCoder
    ) {
        fatalError(
            "init(coder:) has not been implemented"
        )
    }

    // MARK: - Configure

    private func configure() {

        configureAppearance()
        configureViewControllers()
        observeLanguageChanges()
    }

    // MARK: - Appearance

    private func configureAppearance() {

        let appearance =
            UITabBarAppearance()

        appearance.configureWithOpaqueBackground()

        appearance.backgroundColor =
            UIColor(
                named: "neutral"
            )

        // MARK: Normal

        appearance.stackedLayoutAppearance
            .normal
            .iconColor =
            UIColor(
                named: "secondary"
            )

        appearance.stackedLayoutAppearance
            .normal
            .titleTextAttributes = [

                .foregroundColor:
                    UIColor(
                        named: "secondary"
                    ) as Any
            ]

        // MARK: Selected

        appearance.stackedLayoutAppearance
            .selected
            .iconColor =
            UIColor(
                named: "primary"
            )

        appearance.stackedLayoutAppearance
            .selected
            .titleTextAttributes = [

                .foregroundColor:
                    UIColor(
                        named: "primary"
                    ) as Any
            ]

        tabBar.standardAppearance =
            appearance

        tabBar.scrollEdgeAppearance =
            appearance
    }

    // MARK: - View Controllers

    private func configureViewControllers() {

        let homeController =
            HomeController()

        let searchController =
            SearchController()

        let addController =
            MyRestaurantController()

        let profileController =
            ProfileController()

        let homeNavigation =
            NavBarController(
                rootViewController:
                    homeController
            )

        let searchNavigation =
            NavBarController(
                rootViewController:
                    searchController
            )

        let addNavigation =
            NavBarController(
                rootViewController:
                    addController
            )

        let profileNavigation =
            NavBarController(
                rootViewController:
                    profileController
            )

        // MARK: Home

        homeNavigation.tabBarItem =
            UITabBarItem(
                title:
                    Resources.Strings.TabBar.home,
                image:
                    Resources.Images.TabBar.home,
                selectedImage:
                    Resources.Images.TabBar.homeSelected
            )

        // MARK: Search

        searchNavigation.tabBarItem =
            UITabBarItem(
                title:
                    Resources.Strings.TabBar.search,
                image:
                    Resources.Images.TabBar.search,
                selectedImage:
                    Resources.Images.TabBar.search
            )

        // MARK: My Restaurant

        addNavigation.tabBarItem =
            UITabBarItem(
                title:
                    Resources.Strings.TabBar.add,
                image:
                    Resources.Images.TabBar.myRestaurant,
                selectedImage:
                    Resources.Images.TabBar.myRestaurantSelected
            )

        // MARK: Profile

        profileNavigation.tabBarItem =
            UITabBarItem(
                title:
                    Resources.Strings.TabBar.profile,
                image:
                    Resources.Images.TabBar.profile,
                selectedImage:
                    Resources.Images.TabBar.profileSelected
            )

        setViewControllers(
            [
                homeNavigation,
                searchNavigation,
                addNavigation,
                profileNavigation
            ],
            animated: false
        )
    }

    // MARK: - Language

    private func observeLanguageChanges() {

        NotificationCenter.default.addObserver(
            self,
            selector:
                #selector(languageDidChange),
            name:
                .languageDidChange,
            object: nil
        )
    }

    @objc
    private func languageDidChange() {

        guard let controllers =
                viewControllers,
              controllers.count == 4
        else {
            return
        }

        controllers[Tabs.home.rawValue]
            .tabBarItem
            .title =
            Resources.Strings.TabBar.home

        controllers[Tabs.search.rawValue]
            .tabBarItem
            .title =
            Resources.Strings.TabBar.search

        controllers[Tabs.add.rawValue]
            .tabBarItem
            .title =
            Resources.Strings.TabBar.add

        controllers[Tabs.profile.rawValue]
            .tabBarItem
            .title =
            Resources.Strings.TabBar.profile
    }

    // MARK: - Deinit

    deinit {

        NotificationCenter.default.removeObserver(
            self
        )
    }
}
