//
//  BaseController.swift
//  TabeMiru
//
//  Created by Abboskhon Rakhimov on 16/08/26.
//

import UIKit

enum NavBarPosition {
    case right
    case left
}

class BaseController: UIViewController {
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        addViews()
        layoutViews()
        configure()
    }
}

@objc extension BaseController {
    
    func addViews() {}
    
    func layoutViews() {}
    
    func configure() {
        view.backgroundColor = UIColor(named: "bgColor") ?? .white
    }
    
    func navBarLeftButHandler() {
        
    }
    
    func navBarRightButHandler() {
        
    }
}

extension BaseController {
    
    func addNavBarButton(
        at position: NavBarPosition,
        with title: String
    ) {
        
        let button = UIButton(type: .system)
        
        button.setTitle(title, for: .normal)
        button.setTitleColor(
            UIColor(named: "primary"),
            for: .normal
        )
        
        button.titleLabel?.font = Resources.Fonts.Manrope.semiBold(
            size: 15
        )
        
        button.backgroundColor = .clear
        
        switch position {
        case .left:
            button.addTarget(
                self,
                action: #selector(navBarLeftButHandler),
                for: .touchUpInside
            )
            
            navigationItem.leftBarButtonItem = UIBarButtonItem(
                customView: button
            )
            
        case .right:
            button.addTarget(
                self,
                action: #selector(navBarRightButHandler),
                for: .touchUpInside
            )
            
            navigationItem.rightBarButtonItem = UIBarButtonItem(
                customView: button
            )
        }
    }
}
