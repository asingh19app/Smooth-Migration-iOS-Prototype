//  Color+Hex.swift
//
//
//  Created by Linauris Crescioni on 5/6/25.
//

import SwiftUI

extension Color {
    // Existing hex initializer
    init(_ hex: String) {
        var hexSanitized = hex.trimmingCharacters(in: .whitespacesAndNewlines)
        if hexSanitized.hasPrefix("#") {
            hexSanitized.removeFirst()
        }

        var rgb: UInt64 = 0
        Scanner(string: hexSanitized).scanHexInt64(&rgb)

        let red = Double((rgb >> 16) & 0xFF) / 255
        let green = Double((rgb >> 8) & 0xFF) / 255
        let blue = Double(rgb & 0xFF) / 255

        self.init(red: red, green: green, blue: blue)
    }

    // Custom color names
    static let smoothBlue0 = Color("#2C5873")
    static let smoothBlue1 = Color("#406A85")
    static let smoothBlue2 = Color("#548C9D")
    static let smoothBlue3 = Color("#6DA3B0")
    static let smoothBlue4 = Color("#86B9C3")
    static let smoothBlue5 = Color("#9DCCD4")
    static let smoothBlue6 = Color("#B3DDE2")
    static let smoothBlue7 = Color("#C8E8EC")
    static let smoothBlue8 = Color("#DCF2F5")
    static let smoothBlue9 = Color("#EEF9FB")
}
