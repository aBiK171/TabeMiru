//
//  Extensions.swift
//  TabeMiru
//
//  Created by Abboskhon Rakhimov on 20/08/26.
//

import UIKit

extension UITextField {

    func setLeftPadding(
        _ padding: CGFloat
    ) {

        let view = UIView(
            frame: CGRect(
                x: 0,
                y: 0,
                width: padding,
                height: 1
            )
        )

        leftView = view
        leftViewMode = .always
    }
}
