//
//  Color.swift
//  App2_Chapter2
//
//  Created by admin on 8/10/25.
//

import UIKit

class HexColor {
    let BACKGROUNDSCREEN1 = UIColor(hex: "DAD3C8")
    let BACKGROUNDSCREEN2 = UIColor(hex: "FFE5DE")
    let BACKGROUNDSCREEN3 = UIColor(hex: "DCF6E6")
}

extension UIColor {
    convenience init(hex: String) {
        var cString = hex.trimmingCharacters(in: .whitespacesAndNewlines).uppercased()
        if cString.hasPrefix("#") { cString.removeFirst() }
        
        var rgbValue: UInt64 = 0
        Scanner(string: cString).scanHexInt64(&rgbValue)
        
        self.init(
            red: CGFloat((rgbValue & 0xFF0000) >> 16) / 255.0,
            green: CGFloat((rgbValue & 0x00FF00) >> 8) / 255.0,
            blue: CGFloat(rgbValue & 0x0000FF) / 255.0,
            alpha: 1.0
        )
    }
}
