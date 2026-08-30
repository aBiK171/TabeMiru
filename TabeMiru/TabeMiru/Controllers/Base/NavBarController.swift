//
//  NavBarController.swift
//  TabeMiru
//
//  Created by Abboskhon Rakhimov on 16/08/26.
//

import UIKit

final class NavBarController: UINavigationController {
    
    override func viewDidLoad() {
        super.viewDidLoad()
        configure()
    }
    
    private func configure() {
        
        let appearance = UINavigationBarAppearance()
        
        appearance.configureWithOpaqueBackground()
        appearance.backgroundColor = .white
        appearance.shadowColor = .separator
        
        appearance.titleTextAttributes = [
            .foregroundColor: UIColor.darkGray,
            .font: UIFont.systemFont(ofSize: 17)
        ]
        
        navigationBar.standardAppearance = appearance
        navigationBar.scrollEdgeAppearance = appearance
        navigationBar.compactAppearance = appearance
        
        navigationBar.prefersLargeTitles = false
        navigationBar.isTranslucent = false
    }
}
