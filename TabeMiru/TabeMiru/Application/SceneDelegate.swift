//
//  SceneDelegate.swift
//  TabeMiru
//
//  Created by Abboskhon Rakhimov on 16/08/26.
//

import UIKit

class SceneDelegate: UIResponder, UIWindowSceneDelegate {

    var window: UIWindow?

    func scene(
        _ scene: UIScene,
        willConnectTo session: UISceneSession,
        options connectionOptions: UIScene.ConnectionOptions
    ) {
        guard let windowScene = scene as? UIWindowScene else {
            return
        }

        let window = UIWindow(
            windowScene: windowScene
        )

        self.window = window

        showInitialScreen()

        window.makeKeyAndVisible()
    }

    // MARK: - Initial Screen

    private func showInitialScreen() {

        if SessionManager.shared.isLoggedIn {

            let tabBarController = TabBarController()
            window?.rootViewController = tabBarController

        } else {

            let loginController = LoginController()

            let navigationController = UINavigationController(
                rootViewController: loginController
            )

            navigationController.setNavigationBarHidden(
                true,
                animated: false
            )

            window?.rootViewController = navigationController
        }
    }
}
